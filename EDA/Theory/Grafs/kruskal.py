class MFset:
    def __init__(self):
        self._p = {}

    def find(self, x):
        while x in self._p:
            x = self._p[x]
        return x
    
    def merge(self, x, y):
        rx = self.find(x)
        ry = self.find(y)
        if rx != ry:
            self._p[rx] = ry

def MST_Kruskal(edges): # lista de aristas (u,v,weight)
    # versión de MFset que recibe una lista de elementos:
    m   = MFset()
    mst = []
    for (w,u,v) in sorted((w,u,v) for (u,v,w) in edges):
        if m.find(u) != m.find(v):
            m.merge(u,v)
            mst.append((u,v,w))
    # mst es árbol solamente si el grafo era inicialmente conexo
    # es posible parar antes en cuanto len(mst) == nº vértices - 1
    return mst


if __name__ == '__main__':
    print("Traza de Kruskal")
    edges = (('a','b',8),('a','c',4),('a','d',2),('a','e',9),
             ('b','e',5),('b','d',6),('b','c',6),
             ('c','e',1),('c','d',4),
             ('d','e',3))
    print('Traza de Kruskal')
    mst = MST_Kruskal(edges)
    print(mst)
    
