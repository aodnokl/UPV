
class DiGraph:
    
    def __init__(self):
        # dict associating a list of adjacent edges to each vertex
        # each edge is a tuple (destiny, weight)
        self._adj = {} # (adj from adjacents)

    def number_of_nodes(self): # |V|
        return len(self._adj)

    def nodes(self): # para iterar sobre los vértices
        return self._adj.keys()

    def out_degree(self, u):
        return len(self._adj[u])

    def in_degree(self, u): # VERY costly!
        return sum(1 for lst in self._adj.values() for (w, weight) in lst if w == u)
    
    def number_of_edges(self): # |A|
        return sum(self.out_degree(u) for u in self.nodes())
    
    def add_node(self, u):
        if u not in self._adj:
            self._adj[u] = []

    def add_edge(self, u, v, weight=1):
        # let's assume there is no edge (u,v)
        self.add_node(u) # just in case
        self.add_node(v) # just in case
        self._adj[u].append((v,weight))

    def weight_edge(self, u, v):
        # returns None if there is no such edge (u,v)
        if u in self._adj:
            for w,weight in self._adj[u]:
                if v == w:
                    return weight

    def transpose(self):
        resul = DiGraph()
        for u in self.nodes():
            for v,w in self._adj[u]:
                resul.add_edge(v, u, w)
        return resul

    # Problema 9 de contar los vertices tienen el mismo grado de las salidas que el grado de las entradas
    # EL problema es que no es super efectivo, el coste es |V| * (|V| + |A|)
    def mismo_grado(self):
        count = 0
        for u in self._adj:
            if self.in_degree(u) == self.out_degree(u):
                count += 1
        return count

    # Se puede optimizarlo con solo recorriendo una vez en vez de recorrer tantas veces cuantas vertices tengamos
    def mismo_grado_optimizado(self):
        gr_entr = dict()

        for u in self._adj:
            gr_entr[u] = 0

        # El unico coste que tiene esta funcion es este bucle que depende de la cantidad de los vertices
        for u in self._adj:
            for v, w in self._adj[u]:
                gr_entr[v] += 1

        count =  0
        for u in self._adj:
            if gr_entr[u] == len(self._adj[u]):
                count += 1

        return count

    # Problema 10 metodo es_camino
    def es_camino(self, vertice_list):
        if len(vertice_list) == 0:
            raise ValueError
        for v in vertice_list:
            if v not in self._adj:
                return False

        for i in range(len(vertice_list) - 1):
            u = vertice_list[i]
            v = vertice_list[i + 1]

            if not any(destino == v for destino, _ in self._adj[u]):
                return False

        return True

    # El mismo problema pero sin usar el any y usando ya funcion existente como la has_edge
    def es_camino_facil(self, camino):
        if len(camino) == 0:
            raise ValueError

        for i in range(len(camino) - 1):
            u = camino[i]
            v = camino[i + 1]

            if not self.has_edge(u,v):
                return False
        return True
        
    
    #Problema 11 
    def peso_camino(self, camino):
        if len(camino) == 0:
            raise ValueError

        # Caso de que sea solo un veritce entonces su peso es 0
        if len(camino) == 1:
            if camino[0] in self._adj:
                return 0
            return None
        
        peso_total = 0
        for i in range(len(camino) - 1):
            u = camino[i]
            v = camino[i + 1]

            peso = self.weight_edge(u, v)
            if peso is None:
                return None
            peso_total += peso

        return peso_total

    def has_edge(self, u, v):
        return self.weight_edge(u, v) is not None
