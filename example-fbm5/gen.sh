# Casus 1
java -jar ../../rdf2xml/target/rdf2xml.jar fbm1.ttl fbm1.graphml ../../rdf2xml/fbm2graphml.xsl add fbm2-edited.graphml
java -jar ../../rdf2rdf/target/rdf2rdf.jar -i fbm1.ttl -o mim1.ttl -c ../fbm2mim.yaml
java -jar ../../rdf2xml/target/rdf2xml.jar mim1.ttl mim1-n2.graphml ../mim2graphml.xsl add mim2-n2-edited.graphml

# Casus 2
java -jar ../../rdf2rdf/target/rdf2rdf.jar -i fbm1.ttl -i2 fbm2.ttl -o total.ttl
java -jar ../../rdf2xml/target/rdf2xml.jar total.ttl fbm2.graphml ../../rdf2xml/fbm2graphml.xsl add fbm2-edited.graphml
java -jar ../../rdf2rdf/target/rdf2rdf.jar -i total.ttl -o mim2.ttl -c ../fbm2mim.yaml
java -jar ../../rdf2xml/target/rdf2xml.jar mim2.ttl mim2-n2.graphml ../mim2graphml.xsl add mim2-n2-edited.graphml
rm total.ttl

# Casus 1 - alternatief
java -jar ../../rdf2xml/target/rdf2xml.jar fbm1a.ttl fbm1a.graphml ../../rdf2xml/fbm2graphml.xsl add fbm2-edited.graphml
