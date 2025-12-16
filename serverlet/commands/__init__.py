from .pin import handle as handle_pin
from .vck import handle as handle_vck
from .lre import handle as handle_lre
from .lli import handle as handle_lli
from .lpn import handle as handle_lpn
from .lps import handle as handle_lps
from .lpf import handle as handle_lpf
from .lsd import handle as handle_lsd
from .gpi import handle as handle_gpi
from .goi import handle as handle_goi
from .gtm import handle as handle_gtm
from .gsl import handle as handle_gsl
from .jaa import handle as handle_jaa
from .grc import handle as handle_grc
from .emo import handle as handle_emo
from .ebu import handle as handle_ebu
from .eup import handle as handle_eup
from .edo import handle as handle_edo
from .fwo import handle as handle_fwo
from .scl import handle as handle_scl
from .sri import handle as handle_sri
from .sau import handle as handle_sau
from .tcs import handle as handle_tcs
from .tsd import handle as handle_tsd
from .qss import handle as handle_qss
from .qa import handle as handle_qa
from .qac import handle as handle_qac
from .qrc import handle as handle_qrc
from .nch import handle as handle_nch
from .cmt import handle as handle_cmt
from .gxp import handle as handle_gxp
from .gcu import handle as handle_gcu
from .glu import handle as handle_glu
from .sbm import handle as handle_sbm
from .spb import handle as handle_spb
from .ams import handle as handle_ams
from .gpa import handle as handle_gpa
from .pwd import handle as handle_pwd
from .spp import handle as handle_spp
from .gig import handle as handle_gig
from .sne import handle as handle_sne
from .hpc import handle as handle_hpc
from .srp import handle as handle_srp
from .iep import handle as handle_iep
from .ord import handle as handle_ord
from .cfl import handle as handle_cfl
from .cis import handle as handle_cis

COMMAND_REGISTRY = {
    'pin': handle_pin,
    'vck': handle_vck,
    'lre': handle_lre,
    'lli': handle_lli,
    'lpn': handle_lpn,
    'lps': handle_lps,
    'lpf': handle_lpf,
    'lsd': handle_lsd,
    'gpi': handle_gpi,
    'goi': handle_goi,
    'gtm': handle_gtm,
    'gsl': handle_gsl,
    'jaa': handle_jaa,
    'grc': handle_grc,
    'gxp': handle_gxp,
    'gcu': handle_gcu,
    'glu': handle_glu,
    'emo': handle_emo,
    'ebu': handle_ebu,
    'eup': handle_eup,
    'edo': handle_edo,
    'fwo': handle_fwo,
    'scl': handle_scl,
    'sri': handle_sri,
    'sau': handle_sau,
    'tcs': handle_tcs,
    'tsd': handle_tsd,
    'qss': handle_qss,
    'qa': handle_qa,
    'qac': handle_qac,
    'qrc': handle_qrc,
    'nch': handle_nch,
    'cmt': handle_cmt,
    'sbm': handle_sbm,
    'spb': handle_spb,
    'ams': handle_ams,
    'gpa': handle_gpa,
    'pwd': handle_pwd,
    'spp': handle_spp,
    'gig': handle_gig,
    'sne': handle_sne,
    'hpc': handle_hpc,
    'srp': handle_srp,
    'iep': handle_iep,
    'ord': handle_ord,
    'cfl': handle_cfl,
    'cis': handle_cis,
}
