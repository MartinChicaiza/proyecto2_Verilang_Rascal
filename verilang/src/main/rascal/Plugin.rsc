module Plugin

import ParseTree;
import util::Reflective;
import util::IDEServices;
import util::LanguageServer;
import Syntax;

PathConfig pcfg = getProjectPathConfig(|project://verilang|);

set[LanguageService] contribs() = {
    parser(start[Program] (str program, loc src) {
        return parse(#start[Program], program, src);
    })
};

void main() {
    registerLanguage(
        language(pcfg, "Verilang", {"vl"}, "Plugin", "contribs")
    );
}