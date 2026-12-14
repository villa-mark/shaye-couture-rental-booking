-- Shaye Couture — one-time import of
-- "DRESS RENTAL BOOKINGS - Form Responses 1.csv" (the raw Google Form
-- submissions behind the historical rental business).
--
-- Matched against the existing `transactions` table by (customer name,
-- pickup/start date): when a form submission matches an existing transaction,
-- that transaction row is enriched with the form's phone number and Google
-- Drive valid-ID/payment-proof links (data transactions.csv never had).
-- Unmatched form submissions are inserted as new rows in `bookings` instead,
-- since they represent real booking requests not already captured anywhere.
--
-- Note: ~31 rows had a mangled year in their pickup/return date (e.g.
-- "0026", "1026", "1999" instead of "2026") — corrected using the submission
-- Timestamp's year, since month/day were intact in every case.
--
-- RUN ONCE ONLY (ALTER TABLE ADD COLUMN is not safely re-runnable).

ALTER TABLE transactions ADD COLUMN phone TEXT;
ALTER TABLE transactions ADD COLUMN validIdExternalUrl TEXT;
ALTER TABLE transactions ADD COLUMN paymentProofExternalUrl TEXT;

-- 104 form submissions matched an existing transaction — enrich it.
UPDATE transactions SET phone = '09454365557', validIdExternalUrl = 'https://drive.google.com/open?id=159uFffswVB7CfQc68jMY72gtT_eVLbZW', paymentProofExternalUrl = '' WHERE id = 'txn_002';
UPDATE transactions SET phone = '09089909930', validIdExternalUrl = 'https://drive.google.com/open?id=1tlP0_UzxXivZyNkrxyDUfF2AxPWZbc7e', paymentProofExternalUrl = '' WHERE id = 'txn_014';
UPDATE transactions SET phone = '09773091713', validIdExternalUrl = 'https://drive.google.com/open?id=1024mIj8XSR8BbWH2LIEyv61viUKKWGXW', paymentProofExternalUrl = '' WHERE id = 'txn_010';
UPDATE transactions SET phone = '09669110217', validIdExternalUrl = 'https://drive.google.com/open?id=1eFi4-TR5qZZ0ml_WAavATfoRNU7wx5OZ', paymentProofExternalUrl = '' WHERE id = 'txn_005';
UPDATE transactions SET phone = '09762980361', validIdExternalUrl = 'https://drive.google.com/open?id=1ktYkp62bXky7YHaN7px4eTzri75l61km', paymentProofExternalUrl = '' WHERE id = 'txn_023';
UPDATE transactions SET phone = '09606384374', validIdExternalUrl = 'https://drive.google.com/open?id=1yZcW0bTwhIcA-qHab4-rcCugMMkLStI_', paymentProofExternalUrl = '' WHERE id = 'txn_015';
UPDATE transactions SET phone = '09055610528', validIdExternalUrl = 'https://drive.google.com/open?id=1qD7BQzD3LOCwbPOPXqAvcjC4bE1RcY7D', paymentProofExternalUrl = '' WHERE id = 'txn_016';
UPDATE transactions SET phone = '09174459192', validIdExternalUrl = 'https://drive.google.com/open?id=19ul_anHyUSEuVpjbnD_9iN0H-P72rTlD', paymentProofExternalUrl = 'https://drive.google.com/open?id=16ER1Oh-Hot6r-QNwGtkK-nFmfESIpD4g' WHERE id = 'txn_025';
UPDATE transactions SET phone = '09934127142', validIdExternalUrl = 'https://drive.google.com/open?id=1DjdIjm1p_1Gp3WgM6_H9IGB8f-mGf7v-', paymentProofExternalUrl = '' WHERE id = 'txn_017';
UPDATE transactions SET phone = '09489615856', validIdExternalUrl = 'https://drive.google.com/open?id=1KwxIUqKjrENZz4Gsw9j8WpxzoddWTTZp', paymentProofExternalUrl = '' WHERE id = 'txn_021';
UPDATE transactions SET phone = '09604239163', validIdExternalUrl = 'https://drive.google.com/open?id=1tO-svyLGdAUHpdAwI37oRMhiczyEcLUI', paymentProofExternalUrl = '' WHERE id = 'txn_024';
UPDATE transactions SET phone = '09975292405', validIdExternalUrl = 'https://drive.google.com/open?id=1Id2dvZKS-7RQ8HRbvq-VD1isIvxavT3I', paymentProofExternalUrl = '' WHERE id = 'txn_022';
UPDATE transactions SET phone = '09055579632', validIdExternalUrl = 'https://drive.google.com/open?id=1jwJ78odqRkERcvnNYG9QQylyhLz4jz55', paymentProofExternalUrl = '' WHERE id = 'txn_030';
UPDATE transactions SET phone = '09061941356', validIdExternalUrl = 'https://drive.google.com/open?id=1bpuJhYSBrq-IYeO4DgWcoIdeatS3kRxc', paymentProofExternalUrl = '' WHERE id = 'txn_032';
UPDATE transactions SET phone = '9922288592', validIdExternalUrl = 'https://drive.google.com/open?id=1Edbm0agL4JhmHisvRQIVaKiNN7RWg3pS', paymentProofExternalUrl = '' WHERE id = 'txn_033';
UPDATE transactions SET phone = '09052112405', validIdExternalUrl = 'https://drive.google.com/open?id=1s5Iiv9MAe8iMQ07xitnQ4oUz8ZzEnF47', paymentProofExternalUrl = '' WHERE id = 'txn_035';
UPDATE transactions SET phone = '09671928054', validIdExternalUrl = 'https://drive.google.com/open?id=10tze28ryHLsfGrrjEQmIBapSTps3tZ4R', paymentProofExternalUrl = '' WHERE id = 'txn_036';
UPDATE transactions SET phone = '09219732766', validIdExternalUrl = 'https://drive.google.com/open?id=1-0qnH3yIJZRdMA1Hs5b2yjh3crek83yU', paymentProofExternalUrl = 'https://drive.google.com/open?id=1gwtT_gZJ1_E_MkHp9bhHBdtQ9V1vZVkf' WHERE id = 'txn_037';
UPDATE transactions SET phone = '09306859242', validIdExternalUrl = 'https://drive.google.com/open?id=1i-FYnu0PMQ93Zp5CIpDqMv-Ld1D5Q1j9', paymentProofExternalUrl = '' WHERE id = 'txn_039';
UPDATE transactions SET phone = '09542361637', validIdExternalUrl = 'https://drive.google.com/open?id=1CzLTtaODVRbZmo-6klOoSiX3TaUcEcAE', paymentProofExternalUrl = '' WHERE id = 'txn_040';
UPDATE transactions SET phone = '09150411215', validIdExternalUrl = 'https://drive.google.com/open?id=1UU4yNnzov5yn_RnpXyAvxdno20DRrAHb', paymentProofExternalUrl = 'https://drive.google.com/open?id=1vMWipvkIwNaypVb-jGki-42a-t2PDy6-' WHERE id = 'txn_041';
UPDATE transactions SET phone = '09672510608', validIdExternalUrl = 'https://drive.google.com/open?id=1wEmdvzpx0hR9MZNGo7ozxatL4tvH-6Wc', paymentProofExternalUrl = '' WHERE id = 'txn_045';
UPDATE transactions SET phone = '09157354709', validIdExternalUrl = 'https://drive.google.com/open?id=1aQXjuvtk0i-v5IIoVZXyD8_oNvDAJ1ea', paymentProofExternalUrl = 'https://drive.google.com/open?id=1Mn361cIRLKjQgo670tgkEu7Ta0bEmrP3' WHERE id = 'txn_047';
UPDATE transactions SET phone = '09277965496', validIdExternalUrl = 'https://drive.google.com/open?id=1MmxcjrVGlKRPPnbhVQcn25SC3xgH7gFG', paymentProofExternalUrl = '' WHERE id = 'txn_048';
UPDATE transactions SET phone = '09124834798', validIdExternalUrl = 'https://drive.google.com/open?id=1NabUodz4VCbz5zSuBcUAgbWiKFx_M0vw', paymentProofExternalUrl = '' WHERE id = 'txn_049';
UPDATE transactions SET phone = '09239309888', validIdExternalUrl = 'https://drive.google.com/open?id=1VCThkfIIrB9Bfzf4qjgz432YfG16R-5l', paymentProofExternalUrl = '' WHERE id = 'txn_050';
UPDATE transactions SET phone = '09061989812', validIdExternalUrl = 'https://drive.google.com/open?id=1aKy5v7s1Cou8_1dMYIFJb9xBLUeTKe1L', paymentProofExternalUrl = 'https://drive.google.com/open?id=1-UYofe-jeaHhXb37HLcfH-ACrs6m5iAj' WHERE id = 'txn_051';
UPDATE transactions SET phone = '09096888153', validIdExternalUrl = 'https://drive.google.com/open?id=1jitvT9P2WPOr8VkhtYp7QcsFVAlYvFH-', paymentProofExternalUrl = '' WHERE id = 'txn_052';
UPDATE transactions SET phone = '09260372033', validIdExternalUrl = 'https://drive.google.com/open?id=18N-_JRoXtquA4bkine1jtvEzmGhZGFpC', paymentProofExternalUrl = 'https://drive.google.com/open?id=134fb-fLUrgRPZoO1JqoyZbwmcCqSy91i' WHERE id = 'txn_054';
UPDATE transactions SET phone = '09952988761', validIdExternalUrl = 'https://drive.google.com/open?id=1rJ_NwXOzIREP3tynb3WtvYSvOCCxdQOU', paymentProofExternalUrl = '' WHERE id = 'txn_066';
UPDATE transactions SET phone = '09958135462', validIdExternalUrl = 'https://drive.google.com/open?id=1kUFwl9-3JhPqF7oi-eDJQO0U5hruJzCm', paymentProofExternalUrl = 'https://drive.google.com/open?id=1gaC7sH09LImeN5_JqmjpxCni0xyTozBU' WHERE id = 'txn_067';
UPDATE transactions SET phone = '09602428801', validIdExternalUrl = 'https://drive.google.com/open?id=10OWp_a6aupEJtwPpZvLFgnLAs8_Gm6Wa', paymentProofExternalUrl = '' WHERE id = 'txn_068';
UPDATE transactions SET phone = '09052109701', validIdExternalUrl = 'https://drive.google.com/open?id=1o0n1XLmwS6StAJjGOFkwVFFYgI9vBydM', paymentProofExternalUrl = '' WHERE id = 'txn_069';
UPDATE transactions SET phone = '09213726548', validIdExternalUrl = 'https://drive.google.com/open?id=1V5HLwHgKX9zJ-vnu6cK6XfzCaJocBvR9', paymentProofExternalUrl = '' WHERE id = 'txn_070';
UPDATE transactions SET phone = '09514500169', validIdExternalUrl = 'https://drive.google.com/open?id=1S8gWdkpiq3IIulowIOeQXMvueFe3-wnI', paymentProofExternalUrl = 'https://drive.google.com/open?id=1GtKlQtmI_4GyxQKLbG1q3Fwy6vJBhBbc' WHERE id = 'txn_071';
UPDATE transactions SET phone = '09052109701', validIdExternalUrl = 'https://drive.google.com/open?id=1p5JkE8l7rwj8pYrEtxyaCEvWX4BEYG9X', paymentProofExternalUrl = '' WHERE id = 'txn_072';
UPDATE transactions SET phone = '09690937992', validIdExternalUrl = 'https://drive.google.com/open?id=1y9oRxa8EwMUc2BtT9-Jl0fmJE5WLx4pA', paymentProofExternalUrl = '' WHERE id = 'txn_073';
UPDATE transactions SET phone = '(0961) 914 2063', validIdExternalUrl = 'https://drive.google.com/open?id=1DSKUZumjO_dafmQtdXm2R4jRhMYRb1eC', paymentProofExternalUrl = 'https://drive.google.com/open?id=1zZDZEu0HeucmgTmiyuCkwT1exIqaXnKz' WHERE id = 'txn_074';
UPDATE transactions SET phone = '09287138642', validIdExternalUrl = 'https://drive.google.com/open?id=1TJPN_YGuBN57Hx-YQNrb-VgDm3NccwRA', paymentProofExternalUrl = '' WHERE id = 'txn_076';
UPDATE transactions SET phone = '09277966596', validIdExternalUrl = 'https://drive.google.com/open?id=145dVmF5scS5R6IKU2b-texsbguTDRWq9', paymentProofExternalUrl = '' WHERE id = 'txn_075';
UPDATE transactions SET phone = '09287999867', validIdExternalUrl = 'https://drive.google.com/open?id=1kuxcfVwie7XkcSFFzl6xuEKfg_-OAAry', paymentProofExternalUrl = 'https://drive.google.com/open?id=1K0pGmAzwKwahh-l20dnwF4x59VqqJW-e' WHERE id = 'txn_077';
UPDATE transactions SET phone = '09552304748', validIdExternalUrl = 'https://drive.google.com/open?id=1augXXAxKrXKftycW6_Egg428q9SwNvuO', paymentProofExternalUrl = '' WHERE id = 'txn_079';
UPDATE transactions SET phone = '09674911425', validIdExternalUrl = 'https://drive.google.com/open?id=1nYfGB7fnDdDSVd53WLdjcFuaVnkZpCAl', paymentProofExternalUrl = 'https://drive.google.com/open?id=1dwOtJh3Yj4VVo2Icz5gXf-C4rS2YO7a6' WHERE id = 'txn_080';
UPDATE transactions SET phone = '09708777519', validIdExternalUrl = 'https://drive.google.com/open?id=11JRJIhEkr4Fye8usL02DRphR1LzlBueJ', paymentProofExternalUrl = 'https://drive.google.com/open?id=16ZlXWLFeO2zchTHlX3xzqJnIJW9y9tj5' WHERE id = 'txn_081';
UPDATE transactions SET phone = '09703655927', validIdExternalUrl = 'https://drive.google.com/open?id=1tTQHfEqexQ29yE-SNa0fViWxQYUc67Qe', paymentProofExternalUrl = '' WHERE id = 'txn_082';
UPDATE transactions SET phone = '09604691668', validIdExternalUrl = 'https://drive.google.com/open?id=1-EaRZS-o1hAbsgdeYnQzFCMAo8OJiBz_', paymentProofExternalUrl = 'https://drive.google.com/open?id=1sPyzKWqkCq1gZFcBgx1pVZHhnh-2qIM3' WHERE id = 'txn_086';
UPDATE transactions SET phone = '09437076471', validIdExternalUrl = 'https://drive.google.com/open?id=1OoRAfKY1O78dlLrp1aR4fVa1yBQtFcmB', paymentProofExternalUrl = '' WHERE id = 'txn_088';
UPDATE transactions SET phone = '09052109701', validIdExternalUrl = 'https://drive.google.com/open?id=1-I0GkeMUsoml2JWOJ-QwBugapQdxU8ju', paymentProofExternalUrl = '' WHERE id = 'txn_090';
UPDATE transactions SET phone = '09055278922', validIdExternalUrl = 'https://drive.google.com/open?id=1sS5jZTFVJiSvRq8NDRxEfjADGmrza1Hj', paymentProofExternalUrl = '' WHERE id = 'txn_091';
UPDATE transactions SET phone = '09453266256', validIdExternalUrl = 'https://drive.google.com/open?id=1DS04KbxzCkGf0V3Ov402JdMlAIfbI68G', paymentProofExternalUrl = 'https://drive.google.com/open?id=1NfuV-S-MKJ_OYxcfW4im7GN-TBZ-VDKw' WHERE id = 'txn_093';
UPDATE transactions SET phone = '09562296006', validIdExternalUrl = 'https://drive.google.com/open?id=1IXZvrnfKCQnAxwmcUdCE0ChrZBT2eCmS', paymentProofExternalUrl = 'https://drive.google.com/open?id=1DtDi1MJhhT_4mMLdcxkM2w7FpA3edI2n' WHERE id = 'txn_094';
UPDATE transactions SET phone = '09610074343', validIdExternalUrl = 'https://drive.google.com/open?id=1lZHpBGi7vRfoMYbW4gOI2G6E278d0bms', paymentProofExternalUrl = '' WHERE id = 'txn_096';
UPDATE transactions SET phone = '0945 760 3691', validIdExternalUrl = 'https://drive.google.com/open?id=1yUneIl4yfn1IlUME89gpXBOWNSIbwt0s', paymentProofExternalUrl = '' WHERE id = 'txn_097';
UPDATE transactions SET phone = '09989996069', validIdExternalUrl = 'https://drive.google.com/open?id=1QcxlMCPpgl2s0eMwHwbZAGn_KPIEzHOf', paymentProofExternalUrl = '' WHERE id = 'txn_098';
UPDATE transactions SET phone = '09616331026', validIdExternalUrl = 'https://drive.google.com/open?id=1dQvtyt45ui4CgP0t5wwGcvrgIihvWtIN', paymentProofExternalUrl = 'https://drive.google.com/open?id=1XTSkZECMn9CYhlqWc-a06YJn6EwdcOKA' WHERE id = 'txn_099';
UPDATE transactions SET phone = '09763118554', validIdExternalUrl = 'https://drive.google.com/open?id=1mVmtdRdmUNPaqqFNtoYh7pjwPazwVGPF', paymentProofExternalUrl = '' WHERE id = 'txn_100';
UPDATE transactions SET phone = '09541595447', validIdExternalUrl = 'https://drive.google.com/open?id=10h7Ev-gqtTIdTerqTL_rHWVIq1BVdtsl', paymentProofExternalUrl = '' WHERE id = 'txn_101';
UPDATE transactions SET phone = '09103880188', validIdExternalUrl = 'https://drive.google.com/open?id=1SRtJNMlz2Uc21E36HuL8J_x9vKob0xes', paymentProofExternalUrl = 'https://drive.google.com/open?id=1AvGBaAqMQIuzn2FsgNyp4dnxwmc4X58s' WHERE id = 'txn_102';
UPDATE transactions SET phone = '09264024105', validIdExternalUrl = 'https://drive.google.com/open?id=1PGgfKE3XoEB-PVKwCQUxf-Cb-dKYE2kO', paymentProofExternalUrl = 'https://drive.google.com/open?id=1s5Vf27C_cYnB03xN55dkQ8ad_PSyqTtl' WHERE id = 'txn_103';
UPDATE transactions SET phone = '09695332481', validIdExternalUrl = 'https://drive.google.com/open?id=1bwyjsY4ftVsdjKa5H5PRN3CPc9FBVMZo', paymentProofExternalUrl = '' WHERE id = 'txn_104';
UPDATE transactions SET phone = '09706012311', validIdExternalUrl = 'https://drive.google.com/open?id=1jBwqDsXkTMXs2OPkQM91e8FbMdyQBTYF', paymentProofExternalUrl = '' WHERE id = 'txn_105';
UPDATE transactions SET phone = '09465154193', validIdExternalUrl = 'https://drive.google.com/open?id=1On9YgDe10L6AiXa79I9PG_chCvKVeoSI', paymentProofExternalUrl = 'https://drive.google.com/open?id=1ddnlGsctB5giMCOdrgTTbSNKbXy2cDVe' WHERE id = 'txn_106';
UPDATE transactions SET phone = '09389303257', validIdExternalUrl = 'https://drive.google.com/open?id=1nxiR7QSev9jYR8ZBOtgx7q8rAQH4FLhm', paymentProofExternalUrl = 'https://drive.google.com/open?id=1OyARMuGtQ3bRE5oEQ0RaB60Y-EBLeDrZ' WHERE id = 'txn_107';
UPDATE transactions SET phone = '09938101223', validIdExternalUrl = 'https://drive.google.com/open?id=1UKfbTTylV1hsZBUL7bA7ZIKe4jjvXHPy', paymentProofExternalUrl = '' WHERE id = 'txn_108';
UPDATE transactions SET phone = '09614891966', validIdExternalUrl = 'https://drive.google.com/open?id=1dmTqL51UAoIeWTIKNec4IzOEd2nin91n', paymentProofExternalUrl = '' WHERE id = 'txn_109';
UPDATE transactions SET phone = '09430547092', validIdExternalUrl = 'https://drive.google.com/open?id=11yLIK6ARbXit2_xfbU-o1xUyhMA1kfCQ', paymentProofExternalUrl = '' WHERE id = 'txn_110';
UPDATE transactions SET phone = '09696255759', validIdExternalUrl = 'https://drive.google.com/open?id=1VyFaQVmIxtxl7nQ1CgfirTGK4WAek49t', paymentProofExternalUrl = '' WHERE id = 'txn_111';
UPDATE transactions SET phone = '09263718757', validIdExternalUrl = 'https://drive.google.com/open?id=1_QtoE8l7YWbvDh5B3RHktv8cACYHnizX', paymentProofExternalUrl = 'https://drive.google.com/open?id=18iSPND74m8GwosUZCC75BFNEIhQoSXia' WHERE id = 'txn_113';
UPDATE transactions SET phone = '09455914022', validIdExternalUrl = 'https://drive.google.com/open?id=16_N_MWCTxGNLH1ljaqFSFsSfU4b8PYA_', paymentProofExternalUrl = 'https://drive.google.com/open?id=14lnEIpzOm30S7z8dno5fGjGQ27-HsBxB' WHERE id = 'txn_120';
UPDATE transactions SET phone = '09266286972', validIdExternalUrl = 'https://drive.google.com/open?id=14Nv4moKujNlcjztZRC2p9n5rCVOVXZR4', paymentProofExternalUrl = '' WHERE id = 'txn_122';
UPDATE transactions SET phone = '09927184983', validIdExternalUrl = 'https://drive.google.com/open?id=1aMBCm_6HxrRSGSj5uVmKfo4YT_xfW5-g', paymentProofExternalUrl = 'https://drive.google.com/open?id=1Cpz-xQ-o8k5dytbhjcdN4EBhbdg630WY' WHERE id = 'txn_124';
UPDATE transactions SET phone = '09245434462', validIdExternalUrl = 'https://drive.google.com/open?id=1YE363zj3z-2_EF5Q2KnORrdDx0OzgmeQ', paymentProofExternalUrl = '' WHERE id = 'txn_128';
UPDATE transactions SET phone = '09524578535', validIdExternalUrl = 'https://drive.google.com/open?id=1BZREF7HeHpimcTZhL3tzM1Q17BVGiwGs', paymentProofExternalUrl = '' WHERE id = 'txn_129';
UPDATE transactions SET phone = '09562296006', validIdExternalUrl = 'https://drive.google.com/open?id=1bZtsi31QfU-4NR0-QRDy8G6HkUwLCpQE', paymentProofExternalUrl = 'https://drive.google.com/open?id=1g7C7qP8zFOv5WsOWiUVuHInSJl0NxkdW' WHERE id = 'txn_094';
UPDATE transactions SET phone = '09565984222', validIdExternalUrl = 'https://drive.google.com/open?id=12epJqOgsJogwSfzMVUMUybYknexH3cz8', paymentProofExternalUrl = '' WHERE id = 'txn_132';
UPDATE transactions SET phone = '09709463923', validIdExternalUrl = 'https://drive.google.com/open?id=1y1A43C7COCxAs3S7WDdBgtEbwP2xtOMY', paymentProofExternalUrl = '' WHERE id = 'txn_136';
UPDATE transactions SET phone = '09634780396', validIdExternalUrl = 'https://drive.google.com/open?id=15aK9GA2ywT-lvNWmp-yKXNWimkZuJArg', paymentProofExternalUrl = 'https://drive.google.com/open?id=11Kqhlm3jKfrhyUKOAN9lAL3__LQup29f' WHERE id = 'txn_137';
UPDATE transactions SET phone = '09398331413', validIdExternalUrl = 'https://drive.google.com/open?id=12byudt_zAVIeM68ES5tqjGmfSwHBUuci', paymentProofExternalUrl = 'https://drive.google.com/open?id=1fzoSxpt8KtfUeP17pfK8OOfx-bXzwPot' WHERE id = 'txn_144';
UPDATE transactions SET phone = '09551595282', validIdExternalUrl = 'https://drive.google.com/open?id=1qqTfDuRMQtwxXUQ3zv6sTwAUewU0o088', paymentProofExternalUrl = '' WHERE id = 'txn_145';
UPDATE transactions SET phone = '09696156242', validIdExternalUrl = 'https://drive.google.com/open?id=1YBJY3_6bLtRCthgwrLoISbz1v8gBU4EX', paymentProofExternalUrl = '' WHERE id = 'txn_146';
UPDATE transactions SET phone = '09488355084', validIdExternalUrl = 'https://drive.google.com/open?id=1w5LQ-GYxNm7uC9ZfsJMgCempBSz54Y9Z', paymentProofExternalUrl = '' WHERE id = 'txn_149';
UPDATE transactions SET phone = '09758546624', validIdExternalUrl = 'https://drive.google.com/open?id=1kaSpLCpGL4f7_05g8cdWum2pJ-5wZ7H3', paymentProofExternalUrl = 'https://drive.google.com/open?id=1RDl9c8Jjn7_vVJTwmyN_yFS5zD5QLPNM' WHERE id = 'txn_154';
UPDATE transactions SET phone = '09685550030', validIdExternalUrl = 'https://drive.google.com/open?id=1QRutX8WB3DsEBalwEz4QXSsa9OBSRx0o', paymentProofExternalUrl = '' WHERE id = 'txn_155';
UPDATE transactions SET phone = '09389270591', validIdExternalUrl = 'https://drive.google.com/open?id=1YtnRjLYLo514CaNbAQEwdZr5etXNflh3', paymentProofExternalUrl = '' WHERE id = 'txn_167';
UPDATE transactions SET phone = '09951557859', validIdExternalUrl = 'https://drive.google.com/open?id=1NOl0rJmAytyOgnh8Y1TDzg1rggNhBMrH', paymentProofExternalUrl = '' WHERE id = 'txn_176';
UPDATE transactions SET phone = '09668276924', validIdExternalUrl = 'https://drive.google.com/open?id=1v0U37eySKK8XJlPTTMyWols8_4ACdXQ9', paymentProofExternalUrl = '' WHERE id = 'txn_177';
UPDATE transactions SET phone = '09497812057', validIdExternalUrl = 'https://drive.google.com/open?id=1FyIqzKgxTCKZtU83TeL8GjIakIgBAWMq', paymentProofExternalUrl = 'https://drive.google.com/open?id=1kOxsvmoZ5p5D13MbkszaMVZahkSZgIba' WHERE id = 'txn_187';
UPDATE transactions SET phone = '09167026634', validIdExternalUrl = 'https://drive.google.com/open?id=1-tKaLcvNcbTDH1vTJCP7jgElHxPvqwtB', paymentProofExternalUrl = 'https://drive.google.com/open?id=1tjdP7-o7V-H7ZIPZ04yhk2oJMOwyTKvi' WHERE id = 'txn_192';
UPDATE transactions SET phone = '09959338490', validIdExternalUrl = 'https://drive.google.com/open?id=1t8LAjOGUm5WnLhF2aOE6M0gWwLYAVKs8', paymentProofExternalUrl = 'https://drive.google.com/open?id=1dfX0iT2CMeXny8FZOl1a686_MWzV5eMv' WHERE id = 'txn_193';
UPDATE transactions SET phone = '09212477229', validIdExternalUrl = 'https://drive.google.com/open?id=1EUdX-seecHK9jQQwPVw-E3kXFeWC85ml', paymentProofExternalUrl = 'https://drive.google.com/open?id=1HDDZTjGam9imkNy8zJCHw50sb9WFZZrn' WHERE id = 'txn_195';
UPDATE transactions SET phone = '09272793892', validIdExternalUrl = 'https://drive.google.com/open?id=1ornxUKVrzbB1iEwf83P5j46Oa4SsAImt', paymentProofExternalUrl = '' WHERE id = 'txn_197';
UPDATE transactions SET phone = '09297632778', validIdExternalUrl = 'https://drive.google.com/open?id=1DqAyOR7bRweWzCo_Zfi3QuAb5IKg26Sh', paymentProofExternalUrl = 'https://drive.google.com/open?id=1ze4EFUuiJqlxjYqrK6A0gB4IHgRyu9N-' WHERE id = 'txn_200';
UPDATE transactions SET phone = '09567160481', validIdExternalUrl = 'https://drive.google.com/open?id=1rApbELV8cRQJSVCUITooTJSi88IairEi', paymentProofExternalUrl = 'https://drive.google.com/open?id=1l1Rz6dF5VIkcLNl9TrWcy-qi-XmAIHCY' WHERE id = 'txn_201';
UPDATE transactions SET phone = '09661826425', validIdExternalUrl = 'https://drive.google.com/open?id=1LidLIxbGhPkbztHu0rXUNT5Zi1_2tTur', paymentProofExternalUrl = 'https://drive.google.com/open?id=1NiSwO-wv-9D-vOul68XB7DletfiCD19p' WHERE id = 'txn_202';
UPDATE transactions SET phone = '09641667070', validIdExternalUrl = 'https://drive.google.com/open?id=1PoV_HVdbouXlSXBJjnsHNbBOvogpwkXu', paymentProofExternalUrl = 'https://drive.google.com/open?id=1i8NO3DWNiF19_uhC56M7JQnTmP9SRYtQ' WHERE id = 'txn_211';
UPDATE transactions SET phone = '09325524815', validIdExternalUrl = 'https://drive.google.com/open?id=1xy9SlOe_c_jibmgm_4-5kvVc1pGENXx5', paymentProofExternalUrl = 'https://drive.google.com/open?id=1JaGTa0rQupJ0ULqXdnWPJAQ6N4oe0GJA' WHERE id = 'txn_219';
UPDATE transactions SET phone = '09429451494', validIdExternalUrl = 'https://drive.google.com/open?id=1JcA-GBtiYGKOahNKvkld7xFh-cK-icUO', paymentProofExternalUrl = '' WHERE id = 'txn_223';
UPDATE transactions SET phone = '09538540206', validIdExternalUrl = 'https://drive.google.com/open?id=1TJ7HeWAEXpQ7m3VOFRGTlWZ7E611FLYI', paymentProofExternalUrl = '' WHERE id = 'txn_226';
UPDATE transactions SET phone = '09242075335', validIdExternalUrl = 'https://drive.google.com/open?id=1e5gU5b1py87Kn8wKdjTxoboiDXSkErnO', paymentProofExternalUrl = '' WHERE id = 'txn_229';
UPDATE transactions SET phone = '09208199867', validIdExternalUrl = 'https://drive.google.com/open?id=1SVFtmJMuBPRlzl5-cUeBLpMSDpmqaI_J', paymentProofExternalUrl = '' WHERE id = 'txn_222';
UPDATE transactions SET phone = '09634964337', validIdExternalUrl = 'https://drive.google.com/open?id=1Ewaf4DrGCElaYYmVc-wDQghzA3aBgVFQ', paymentProofExternalUrl = 'https://drive.google.com/open?id=11eY2_6AU_jbrl48Njf7dIkCeBC0n1sRE' WHERE id = 'txn_233';
UPDATE transactions SET phone = '09947072354', validIdExternalUrl = 'https://drive.google.com/open?id=1c9e7IAn4wdHCE4Qrv62AmWtzW8oWDOIO', paymentProofExternalUrl = 'https://drive.google.com/open?id=19nOrUtFPqc4oc2mh_tF9p3yokCtBpH0u' WHERE id = 'txn_236';
UPDATE transactions SET phone = '09347628776', validIdExternalUrl = 'https://drive.google.com/open?id=1sDTBsD1bISYxFwctsQuD5lBflhKyOJa1', paymentProofExternalUrl = 'https://drive.google.com/open?id=1qlGLuEgngmlfTBM_WdDD9hy2Wzktp9c-' WHERE id = 'txn_240';
UPDATE transactions SET phone = '09151926902', validIdExternalUrl = 'https://drive.google.com/open?id=1DVDd1VS9jfxQ0M2pACd9d3LkOB3t1__1', paymentProofExternalUrl = 'https://drive.google.com/open?id=1wSapQgmIgwBLFvIbUMvjAUZ8Z6TnDV3_' WHERE id = 'txn_250';

-- 148 form submissions with no matching transaction — new bookings.
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_001', 'Rental', 'Trisha Maye Villaher', '09625770832', 'Basak San Nicolas, Cebu city', 'IVORY (White)', '2026-09-15', 2, '2026-09-15', '2026-09-15', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: trisha; Size: SMALL; Payment: GCash; Pickup time: 5:00:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1w2QvdkLi9PHyTYzc86-kE6QqgCDYRds3', 'https://drive.google.com/open?id=1WN2IVDX61NNpBBeuKTE85EF9RJqFo8hm', 'Pending owner review', '2026-09-06T19:16:31.000Z', '2026-09-06T19:16:31.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_002', 'Rental', 'ns', 'bb', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-08-09', 13, '2026-08-09', '2026-08-22', 'Delivery', '9:12:00 AM', 0, '', '', '', 'FB/IG: bb; Size: SMALL; Payment: COD; Pickup time: 9:12:00 AM; Return time: 7:00:00 AM', 'https://drive.google.com/open?id=1-sOix7tNHcWAAjVfCzPQrIeW0RBO-LNC', 'https://drive.google.com/open?id=1hZHLRxYCcNZwSoqsj_eM-CT-UkHjfejJ', 'Pending owner review', '2026-09-24T19:10:55.000Z', '2026-09-24T19:10:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_003', 'Rental', 'Alexandra', '09543487241', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-02-10', 59, '2026-02-10', '2026-04-10', 'Delivery', '5:00:00 AM', 0, '', '', '', 'FB/IG: alexandraxdesam; Size: SMALL; Payment: Bank Transfer; Pickup time: 5:00:00 AM; Return time: 3:00:00 AM', 'https://drive.google.com/open?id=1ESGbQA11lNDg2I1hXAfQga44K5qAdm_9', 'https://drive.google.com/open?id=1AlZoDKXFHvUFZQWK--wkBZPpmidbG3D9', 'Pending owner review', '2026-09-26T05:05:20.000Z', '2026-09-26T05:05:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_004', 'Rental', 'Janna Althea Cabras', '09621936289', 'Basak San Nicolas, Cebu city', 'Aurelia pink', '2026-09-28', 3, '2026-09-28', '2026-10-01', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Janna Althea Mirafuentes Cabras; Size: SMALL; Payment: COD; Pickup time: 1:00:00 AM; Return time: 3:00:00 AM', 'https://drive.google.com/open?id=1B4mQc_VQz97tlaQAwMyrJXd6tsEA65EJ', '', 'Pending owner review', '2026-09-26T06:20:09.000Z', '2026-09-26T06:20:09.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_005', 'Rental', 'Naice Servilleta', '09222104892', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ROSELLE (Plum Red)', '2026-10-07', 2, '2026-10-07', '2026-10-09', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Nai Ce; Payment: COD; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=17lIuTZHlTWo3aRtLSbH360V0sq8_3UW-', '', 'Pending owner review', '2026-09-27T09:08:38.000Z', '2026-09-27T09:08:38.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_007', 'Rental', 'Trisha B Oyoa', '09703759461', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Vienna (Cherry)', '2026-09-29', 1, '2026-09-29', '2026-09-30', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: Trisha Oyoa; Size: SMALL; Payment: Bank Transfer; Pickup time: 12:00:00 PM; Return time: 4:00:00 PM', 'https://drive.google.com/open?id=1mKW0UzSzq151c1_o-NGtnOtsWr0HVVZl', 'https://drive.google.com/open?id=13TUX4r7KBQwnfFZwsK3FxqWyy6C4NOI_', 'Pending owner review', '2026-09-27T23:04:31.000Z', '2026-09-27T23:04:31.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_008', 'Rental', 'JANINE CLAIRE GERAT', '09301084109', 'Basak San Nicolas, Cebu city', 'VALENTINA (Plum Red)', '2026-11-22', 3, '2026-11-22', '2026-11-25', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Clairee Janine; Size: SMALL; Payment: COD; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1izCVC8biP-5plfjShUygLUDbmzon7OMt', '', 'Pending owner review', '2026-09-29T03:24:51.000Z', '2026-09-29T03:24:51.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_009', 'Rental', 'Nathalie Taborada', '09630391940', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ROSELLE (Plum Red)', '2026-09-30', 1, '2026-09-30', '2026-10-01', 'Delivery', '11:30:00 AM', 0, '', '', '', 'FB/IG: Nathalie Taborada; Size: SMALL; Payment: COD; Pickup time: 11:30:00 AM; Return time: 7:30:00 PM', 'https://drive.google.com/open?id=1XtHfZHhj-yTkb8gIbieXdKBgLHJH9ytT', '', 'Pending owner review', '2026-09-29T21:39:43.000Z', '2026-09-29T21:39:43.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_013', 'Rental', 'Majolica Santos', '09292959601', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Celeste (White)', '2026-10-02', 2, '2026-10-02', '2026-10-02', 'Delivery', '5:00:00 PM', 0, '', '', '', 'FB/IG: Valkyrieshay; Size: SMALL; Payment: GCash; Pickup time: 5:00:00 PM; Return time: 11:00:00 PM', 'https://drive.google.com/open?id=1UG7czN_I5MyeQbIg_bdFyqFU-zAXy8Pb', '', 'Pending owner review', '2026-10-02T03:12:51.000Z', '2026-10-02T03:12:51.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_015', 'Rental', 'Veronica Isabel Ursal', '09212711018', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-10-04', 1, '2026-10-04', '2026-10-05', 'Delivery', '11:30:00 AM', 0, '', '', '', 'FB/IG: Lallaine Sy; Size: SMALL; Payment: COD; Pickup time: 11:30:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1bw2z6kMVV-jg98a42jHEF4LZDct0zyCo', '', 'Pending owner review', '2026-10-03T22:14:03.000Z', '2026-10-03T22:14:03.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_016', 'Rental', 'Jennifer Trazona', '09478490366', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-06-10', 61, '2026-06-10', '2026-08-10', 'Delivery', '4:00:00 AM', 0, '', '', '', 'FB/IG: FB: Jennifer Trazona; Size: SMALL; Payment: GCash; Pickup time: 4:00:00 AM; Return time: 5:00:00 AM', 'https://drive.google.com/open?id=1ntkjeSBVmhPdDgzXVAo2Dvo0Mltiszpe', 'https://drive.google.com/open?id=1XzLQnEjL3yHPMUd3O70cPfuYY-r33Aq7', 'Pending owner review', '2026-10-05T06:24:44.000Z', '2026-10-05T06:24:44.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_019', 'Rental', 'Zabynah Faye', '09606384374', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Vienna (Cherry)', '2026-10-09', 1, '2026-10-09', '2026-10-10', 'Delivery', '3:30:00 PM', 0, '', '', '', 'FB/IG: Zabynah Faye; Size: SMALL; Payment: COD; Pickup time: 3:30:00 PM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1qTBWqZcMHfSA71xeDAGwhV8zKJP0DvAT', '', 'Pending owner review', '2026-10-09T02:02:43.000Z', '2026-10-09T02:02:43.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_022', 'Rental', 'Ritchelle Catadman', '09932501336', 'Basak San Nicolas, Cebu city', 'Angel (White)', '2026-10-12', 2, '2026-10-12', '2026-10-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Ayumi Chin; Size: SMALL; Payment: GCash; Pickup time: 9:30:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1pzYDq3X4ZCXu0XOPnPGBGO3KRAem2iPE', 'https://drive.google.com/open?id=1csY8ZZLP61y9cRZdnmV-Vn4JvIY3fwWe', 'Pending owner review', '2026-10-10T23:58:54.000Z', '2026-10-10T23:58:54.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_027', 'Rental', 'Hazel Ann L. Aguitong', '09604692404', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-10-24', 2, '2026-10-24', '2026-10-26', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Hazel Ann Aguitong; Size: Medium; Payment: COD; Pickup time: 12:30:00 PM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1Gp9ey_ufz9obSJDUjT23bfNCYgSCZxEC', '', 'Pending owner review', '2026-10-14T03:04:30.000Z', '2026-10-14T03:04:30.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_033', 'Rental', 'Jo-ann Bahian', '09367303798', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'CELINE (Pink)', '2026-10-25', 1, '2026-10-25', '2026-10-26', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Jo-ann Bahian; Size: Small; Payment: Bank Transfer; Pickup time: 1:00:00 PM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1-WxY_sEINT1r-TflkuGCODr0H8c-3H52', 'https://drive.google.com/open?id=1VT-VYcQIkr5tpCA1q9Ko63w9A2SQfLlw', 'Pending owner review', '2026-10-18T01:50:24.000Z', '2026-10-18T01:50:24.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_036', 'Rental', 'Ciairah Gail Tinga', '9531223157', 'Basak San Nicolas, Cebu city', 'SAKURA (Pink)', '2026-10-24', 1, '2026-10-24', '2026-10-25', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: _sheciaishai; Size: Medium; Payment: COD; Pickup time: 8:00:00 AM; Return time: 4:00:00 PM', 'https://drive.google.com/open?id=17GmHgTcCOJXBFOMA8c17lAArmiN3cVBK', '', 'Pending owner review', '2026-10-19T06:17:12.000Z', '2026-10-19T06:17:12.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_038', 'Rental', 'Jen Rivera', '09859478161', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-10-22', 1, '2026-10-22', '2026-10-23', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Li Ng; Size: Small; Payment: COD; Pickup time: 3:30:00 PM; Return time: 9:30:00 PM', 'https://drive.google.com/open?id=1S8TCnvLQz43aWZPpRCf-SQvbySibrZCC', '', 'Pending owner review', '2026-10-19T12:30:28.000Z', '2026-10-19T12:30:28.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_039', 'Rental', 'Roselle', '09458807418', 'Basak San Nicolas, Cebu city', 'ROSELLE (Plum Red)', '2026-12-03', 4, '2026-12-03', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: SE Elles; Size: Small; Payment: COD; Pickup time: 6:00:00 PM; Return time: 6:00:00 PM', 'https://drive.google.com/open?id=1fY12P1Rj8Nt10-PHTwlRTqw4rMxtLuuR', '', 'Pending owner review', '2026-10-19T18:10:08.000Z', '2026-10-19T18:10:08.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_041', 'Rental', 'Fierre Marie Daquiado', '09197598560', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SAKURA (Pink)', '2026-10-29', 1, '2026-10-29', '2026-10-30', 'Delivery', '7:00:00 AM', 0, '', '', '', 'FB/IG: quaer.1; Size: Small; Payment: COD; Pickup time: 7:00:00 AM; Return time: 6:00:00 PM', 'https://drive.google.com/open?id=1XYSQMG4Vb4dyuhVdrshkm8U66D5BFzOD', '', 'Pending owner review', '2026-10-21T05:18:54.000Z', '2026-10-21T05:18:54.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_048', 'Rental', 'Mechell ramas', '09309463329', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'VALENTINA (Plum Red)', '2026-10-24', 3, '2026-10-24', '2026-10-27', 'Delivery', '2:30:00 PM', 0, '', '', '', 'FB/IG: Mechell Ramas; Size: Medium; Payment: GCash; Pickup time: 2:30:00 PM; Return time: 3:00:00 PM', 'https://drive.google.com/open?id=1JMjRk77eFeba_w1ZHkeBeFh7YsIfqI7-', '', 'Pending owner review', '2026-10-22T04:08:00.000Z', '2026-10-22T04:08:00.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_050', 'Rental', 'charish marturillas', '09633871206', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-10-25', 1, '2026-10-25', '2026-10-26', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: iamsansaiii; Size: Small; Payment: GCash; Pickup time: 1:00:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1thh3VZhicZicGC5zQOhWvCxDiW48jEtl', '', 'Pending owner review', '2026-10-22T06:37:00.000Z', '2026-10-22T06:37:00.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_051', 'Rental', 'Tricia Labang', '09669122428', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Celeste (White)', '2026-10-25', 1, '2026-10-25', '2026-10-26', 'Delivery', '1:00:00 AM', 0, '', '', '', 'FB/IG: trishyaaanggggg; Size: Small; Payment: GCash; Pickup time: 1:00:00 AM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=124HadF7YxZFYCErh8T5ftP3u3yTKaK3n', '', 'Pending owner review', '2026-10-22T06:40:30.000Z', '2026-10-22T06:40:30.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_052', 'Rental', 'CARINGAL JELLY MAE B', '09634884624', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ROSE (Pink)', '2026-10-25', 1, '2026-10-25', '2026-10-26', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Jelly Mae Caringal; Size: Small; Payment: Bank Transfer; Pickup time: 1:00:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1Mi592aAbYDZydzLXeJoNuuah6QBYtSgF', 'https://drive.google.com/open?id=1VIFi7r9OIDmAEV_o3bpou3G8U9WJ1X8a', 'Pending owner review', '2026-10-22T06:42:20.000Z', '2026-10-22T06:42:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_053', 'Rental', 'Samantha Gine A. Ortega', '09096663356', 'Basak San Nicolas, Cebu city', 'SERENA (Ice Cream)', '2026-10-25', 2, '2026-10-25', '2026-10-24', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Samantha Gine; Size: Small; Payment: COD; Pickup time: 5:00:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=11ClW6W_Lu-K9jRVmXp5wykGz4mj4iC_D', '', 'Pending owner review', '2026-10-22T10:27:48.000Z', '2026-10-22T10:27:48.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_054', 'Rental', 'Arah karyll Fuentes', '09502279671', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Eloise (Beige)', '2026-10-23', 2, '2026-10-23', '2026-10-25', 'Delivery', '7:00:00 AM', 0, '', '', '', 'FB/IG: Arah Karyll Fuentes; Size: Small; Payment: GCash; Pickup time: 7:00:00 AM; Return time: 3:00:00 PM', 'https://drive.google.com/open?id=1isSK5sWXAnvLB04EdEUX1av-XYTOW1Ly', '', 'Pending owner review', '2026-10-22T17:54:04.000Z', '2026-10-22T17:54:04.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_055', 'Rental', 'Prescious Ayah Bauntad', '09952988761', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SERENA (Ice Cream)', '2026-10-30', 2, '2026-10-30', '2026-11-01', 'Delivery', '2:00:00 PM', 0, '', '', '', 'FB/IG: Prescious Morfe Bauntad; Size: Small; Payment: GCash; Pickup time: 2:00:00 PM; Return time: 3:30:00 PM', 'https://drive.google.com/open?id=1YRVD5Y2Bw72LPiDJjLcPyblfmNyTXTpY', '', 'Pending owner review', '2026-10-23T00:59:23.000Z', '2026-10-23T00:59:23.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_056', 'Rental', 'Aeliyatt Shahannah Mari Tecson', '09691485590', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Athena (sky blue)', '2026-10-24', 1, '2026-10-24', '2026-10-25', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: Aeliyatt Tecson; Size: Medium; Payment: GCash; Pickup time: 9:00:00 AM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1rhH_DTvEQsUA6R7c2Aa7ebdE1s0zAuAV', 'https://drive.google.com/open?id=1eItK2lTDmpmhZDXxZcfbe8owPwI1dr0t', 'Pending owner review', '2026-10-23T08:51:47.000Z', '2026-10-23T08:51:47.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_057', 'Rental', 'Luisadelapena', '09949732695', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Celeste (White)', '2026-10-27', 1, '2026-10-27', '2026-10-28', 'Delivery', '1:30:00 PM', 0, '', '', '', 'FB/IG: Luisa delapena; Size: Medium; Payment: COD; Pickup time: 1:30:00 PM; Return time: 1:30:00 PM', 'https://drive.google.com/open?id=13DxsVZ9Q5IazK_NbqeXGAudhz7KUWYx8', '', 'Pending owner review', '2026-10-23T11:29:21.000Z', '2026-10-23T11:29:21.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_058', 'Rental', 'Mitzu Jona Arellano', '09062691656', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-12-04', 3, '2026-12-04', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Yu Na; Size: Medium; Payment: COD; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1ah5h4eiK0r41bsY5yZA78v5Rh7ubM4JC', 'https://drive.google.com/open?id=1CsjM7gZ_M56i7GVllPbdTewyzofnJMTJ', 'Pending owner review', '2026-10-23T12:27:54.000Z', '2026-10-23T12:27:54.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_068', 'Rental', 'RAVEN RYME SOLLANO', '09277966596', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Cathaleya (Burgundy)', '2026-12-30', 2, '2026-12-30', '2026-10-31', 'Delivery', '7:00:00 AM', 0, '', '', '', 'FB/IG: Raven Ryme Sollank; Size: Small; Payment: COD; Pickup time: 7:00:00 AM; Return time: 11:00:00 AM', 'https://drive.google.com/open?id=16WddBWK2eLjzoIDMKhpGgny-kHc70nxb', '', 'Pending owner review', '2026-10-30T05:52:55.000Z', '2026-10-30T05:52:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_072', 'Rental', 'Jovelle Balingit', '09670265795', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-10-20', 11, '2026-10-20', '2026-10-31', 'Delivery', '3:00:00 PM', 0, '', '', '', 'FB/IG: Heaven Lee; Size: Small; Payment: COD; Pickup time: 3:00:00 PM; Return time: 7:00:00 AM', 'https://drive.google.com/open?id=1eIvSRPFZF8yVHZe2joLOBNNoQsoxja-3', '', 'Pending owner review', '2026-10-30T09:04:49.000Z', '2026-10-30T09:04:49.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_073', 'Rental', 'Shella Marie Avenido', '09678368827', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Red Dress', '2026-10-30', 2, '2026-10-30', '2026-11-01', 'Delivery', '10:20:00 AM', 0, '', '', '', 'FB/IG: Ava Quinn; Size: Medium; Payment: GCash; Pickup time: 10:20:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1GlwD5zAqv1_y6DcJCW5HNud0YM9TsEIo', '', 'Pending owner review', '2026-10-30T09:22:18.000Z', '2026-10-30T09:22:18.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_075', 'Rental', 'Andrei Leonoras', '09668445400', 'Basak San Nicolas, Cebu city', 'Vienna (Cherry)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Andrei Liu; Size: Small; Payment: Bank Transfer; Pickup time: 8:00:00 AM; Return time: 6:00:00 PM', 'https://drive.google.com/open?id=1QjEWVcyHHO-aDi8nhI4guXy3T6O89IE9', 'https://drive.google.com/open?id=1ckRzZC30df2Cn3kgfEwkNi_Mrfzraoxb', 'Pending owner review', '2026-10-30T14:47:41.000Z', '2026-10-30T14:47:41.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_079', 'Rental', 'Mary Joy Ranara', '09610566190', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Allesia (Cream)', '2026-10-31', 1, '2026-10-31', '2026-11-01', 'Delivery', '5:00:00 AM', 0, '', '', '', 'FB/IG: Mary Ranara; Size: Medium; Payment: GCash; Pickup time: 5:00:00 AM; Return time: 5:00:00 AM', 'https://drive.google.com/open?id=1FVu_fUuhgLNSZsUFvf4dQrSCg-fYfqGb', '', 'Pending owner review', '2026-10-31T03:46:37.000Z', '2026-10-31T03:46:37.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_080', 'Rental', 'Ashly pawaan', '09665678379', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ashley', '2026-11-01', 1, '2026-11-01', '2026-11-02', 'Delivery', '4:30:00 PM', 0, '', '', '', 'FB/IG: Itsme_ashly_; Size: Medium; Payment: GCash; Pickup time: 4:30:00 PM; Return time: 4:30:00 PM', 'https://drive.google.com/open?id=1NBl7arNNWFIjpAEVr9bv-XSlrw7pClug', '', 'Pending owner review', '2026-10-31T08:24:35.000Z', '2026-10-31T08:24:35.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_081', 'Rental', 'Randel Jay Mendaros', '09293696844', 'Basak San Nicolas, Cebu city', 'Angel (White)', '2026-11-03', 1, '2026-11-03', '2026-11-04', 'Pickup', 'Customer pickup', 0, '', '', '', 'Size: Small; Payment: GCash; Pickup time: 12:30:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1bXtUrwQTdwMLMurn0aCmrkcYJGrALC0Q', 'https://drive.google.com/open?id=1IePwu-qYaD_puD97fFrR7NdaLcdINoTk', 'Pending owner review', '2026-11-01T04:06:03.000Z', '2026-11-01T04:06:03.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_083', 'Rental', 'antoniette reyes', '09089959565', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-11-03', 31, '2026-11-03', '2026-12-04', 'Delivery', '5:00:00 AM', 0, '', '', '', 'FB/IG: antoniette reyes; Size: Small; Payment: Bank Transfer; Pickup time: 5:00:00 AM; Return time: 11:30:00 AM', 'https://drive.google.com/open?id=1WT9Ka6toNJxLahMWRf-1fjJ-vH0aN2Wy', 'https://drive.google.com/open?id=1GRUnm4lZ5YJ_TtH0DaxWXtiwyZe_M4AC', 'Pending owner review', '2026-11-03T02:29:20.000Z', '2026-11-03T02:29:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_085', 'Rental', 'Maeliza Gail Amoroso', '09305844357', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Eloise (Beige)', '2026-09-12', 2, '2026-09-12', '2026-09-14', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Mael Amor; Size: Small; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=14LTrj7Z6nOS9Kz47Yphw3GTiOkCX3OvW', 'https://drive.google.com/open?id=1-bJAeSYWAaJ7MeNCobwHpN_bEBDnRHyr', 'Pending owner review', '2026-11-04T04:02:06.000Z', '2026-11-04T04:02:06.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_086', 'Rental', 'Niña Angelique Calabroso', '0993 638 1347', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Pink dress (big ribbon at the back)', '2026-11-06', 1, '2026-11-06', '2026-11-07', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Niña Piñez Calabroso; Size: Small; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=12B8GU-laShfcLIIWZFsSEgbwXb07SXZm', 'https://drive.google.com/open?id=1BaCggMS5IdkOA-a38qlUmdLXfk10Qtc0', 'Pending owner review', '2026-11-04T06:49:14.000Z', '2026-11-04T06:49:14.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_089', 'Rental', 'Krystille Anne Rodrigo', '09244624901', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Vienna (Cherry)', '2026-08-11', 61, '2026-08-11', '2026-10-11', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: Krystille Anne Rodrigo; Size: Small; Payment: Bank Transfer; Pickup time: 12:00:00 PM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=160Vdn28kqqWQv5wq0sfdPsZybG2HzVTt', 'https://drive.google.com/open?id=1YLW-bwX072u8cmuqXe1L3riATxDdpgBY', 'Pending owner review', '2026-11-04T18:37:07.000Z', '2026-11-04T18:37:07.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_092', 'Rental', 'Fernandez, Dannah Marie B.', '09615769661', 'Basak San Nicolas, Cebu city', 'Allesia (Cream)', '2026-11-11', 3, '2026-11-11', '2026-11-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Marie Fernandez; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 2:30:00 PM', 'https://drive.google.com/open?id=1kWz_2mwPmb35q4tEU5SPcpJWk5aUMG3J', '', 'Pending owner review', '2026-11-05T18:15:09.000Z', '2026-11-05T18:15:09.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_094', 'Rental', 'Mary Nichole Hera', '0992158131', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-11-07', 1, '2026-11-07', '2026-11-08', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Mary Nichole Hera; Payment: COD; Pickup time: 1:00:00 PM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=13u5Ut6FNJlfMnPiAzBhTjfBR_dZN0GdZ', '', 'Pending owner review', '2026-11-06T22:38:20.000Z', '2026-11-06T22:38:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_098', 'Rental', 'Niña Nicole A. Sumalinog', '09240290816', 'Basak San Nicolas, Cebu city', '', '2026-11-11', 1, '2026-11-11', '2026-11-12', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Niña Sumalinog; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1KKoE7vgv_rQHt4kzkWSD1HLCLXS6aGlz', '', 'Pending owner review', '2026-11-08T01:15:16.000Z', '2026-11-08T01:15:16.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_104', 'Rental', 'Ezra Ezykiel Babao Frenila', '09099498336', 'Basak San Nicolas, Cebu city', 'Pink Cowboy', '2026-11-10', 2, '2026-11-10', '2026-11-12', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Ezra Ezykiel Babao Frenila; Size: Small; Payment: COD; Pickup time: 1:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1QOGuEk9ch1zFc1T6m0u2E-SqWShHKaE_', '', 'Pending owner review', '2026-11-09T07:45:43.000Z', '2026-11-09T07:45:43.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_106', 'Rental', 'Jeslyn claire sabas manulat', '09560147944', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'CELINE (Pink)', '2026-11-25', 2, '2026-11-25', '2026-11-25', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Just_claire; Size: Medium; Payment: COD; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1qBHoOWAaUOaer1WgEI9iR2qsR3pJbm_K', '', 'Pending owner review', '2026-11-10T15:28:03.000Z', '2026-11-10T15:28:03.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_110', 'Rental', 'Maricar Abapo', '09278746019', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Belle', '2026-11-14', 1, '2026-11-14', '2026-11-15', 'Delivery', '7:06:00 AM', 0, '', '', '', 'FB/IG: Maricar abapo; Size: Small; Payment: GCash; Pickup time: 7:06:00 AM; Return time: 8:00:00 AM', 'https://drive.google.com/open?id=1zmTnEP45o6Gua5YJVWQWZ4UXLgAKVrdL', '', 'Pending owner review', '2026-11-13T17:09:20.000Z', '2026-11-13T17:09:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_112', 'Rental', 'SANDARA UY', '09811630637', 'Basak San Nicolas, Cebu city', 'SAKURA (Pink)', '2026-11-27', 1, '2026-11-27', '2026-11-28', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: San dara; Size: Small; Payment: GCash; Pickup time: 9:00:00 AM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1lY6mmDCdAQA-vW8n_V0LQjpj788_cUgl', '', 'Pending owner review', '2026-11-14T00:10:33.000Z', '2026-11-14T00:10:33.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_113', 'Rental', 'Mae Borromeo', '0945 325 4202', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Stacy', '2026-12-10', 2, '2026-12-10', '2026-12-12', 'Delivery', '7:30:00 PM', 0, '', '', '', 'FB/IG: Mae Borromeo; Size: Small; Payment: GCash; Pickup time: 7:30:00 PM; Return time: 7:30:00 PM', 'https://drive.google.com/open?id=1HS_05KeEjzOcBO6C371dubLLUjIeoJDq', '', 'Pending owner review', '2026-11-14T00:42:42.000Z', '2026-11-14T00:42:42.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_116', 'Rental', 'ABIGAIL ANGEL A. ALIMENTO', '09622430212', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SERENA (Ice Cream)', '2026-11-17', 2, '2026-11-17', '2026-11-19', 'Delivery', '2:30:00 AM', 0, '', '', '', 'FB/IG: ABIGAIL ANGEL ALIMENTO; Size: Small; Payment: GCash; Pickup time: 2:30:00 AM; Return time: 2:30:00 AM', 'https://drive.google.com/open?id=1yEzV8e-vYqGcBi5HCgUyuIEpiemBl916', 'https://drive.google.com/open?id=1hAJWk3ugcicwTJcFHNdxaBYHkM7BUYI4', 'Pending owner review', '2026-11-15T01:34:38.000Z', '2026-11-15T01:34:38.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_118', 'Rental', 'Ma. April Jane Pelonio', '09954630045', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Cathaleya (Burgundy)', '2026-11-22', 1, '2026-11-22', '2026-11-23', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Abril Navarrete Pelonio; Size: Medium; Payment: COD; Pickup time: 10:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1KB-EyklTC1zVMGpn7ihidQ1oGDM7XSq7', '', 'Pending owner review', '2026-11-15T13:17:23.000Z', '2026-11-15T13:17:23.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_119', 'Rental', 'Le Sushin Bejrr', '09605624799', 'Basak San Nicolas, Cebu city', 'Amora', '2026-11-19', 1, '2026-11-19', '2026-11-20', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Shin Su; Size: Small; Payment: GCash; Pickup time: 4:00:00 PM; Return time: 11:00:00 PM', 'https://drive.google.com/open?id=14NJwGm5ETeEMiQWB1s8xGme2AxFgt1At', 'https://drive.google.com/open?id=1EtWmOBIgvMb06mwZsCkbwOoUyUvQqSPc', 'Pending owner review', '2026-11-15T22:26:45.000Z', '2026-11-15T22:26:45.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_120', 'Rental', 'Ashly Villamor Para-on', '09310505797', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Pink Rodeo Cowgirl', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Ashley Villamor; Size: Medium; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 3:00:00 PM', 'https://drive.google.com/open?id=1FtLC6wBIAr7Pt8xK2thmNNhletie23UR', 'https://drive.google.com/open?id=1wTIfPxHvCXAq-M3kMcLVL342Q1rQjd7K', 'Pending owner review', '2026-11-16T09:05:46.000Z', '2026-11-16T09:05:46.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_122', 'Rental', 'Rachel Baltazar', '09696058800', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2028-11-27', 2, '2028-11-27', '2026-11-29', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Rachel Mae; Size: Small; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 3:00:00 PM', 'https://drive.google.com/open?id=1bg-sdx0-IQ60M1ZHS1c5cNOMpm6izcqn', 'https://drive.google.com/open?id=1BNR83Q_uKldV0-k8T3qBLWs0iHAwqeo7', 'Pending owner review', '2026-11-17T01:39:51.000Z', '2026-11-17T01:39:51.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_124', 'Rental', 'Mery Ann Sabandeja', '09565778346', 'Basak San Nicolas, Cebu city', 'Stacy', '2026-11-18', 2, '2026-11-18', '2026-11-20', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Meri Anna; Size: Medium; Payment: COD; Pickup time: 12:30:00 PM; Return time: 7:30:00 PM', 'https://drive.google.com/open?id=1qRo5j7GrnmZ1o2gfksgV4Jv0lta4Mccl', '', 'Pending owner review', '2026-11-17T22:18:57.000Z', '2026-11-17T22:18:57.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_126', 'Rental', 'AIZA MILLAN', '09616182495', 'Basak San Nicolas, Cebu city', 'ROSE (Pink)', '2026-12-05', 2, '2026-12-05', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Aiza Acujedo Millan; Size: Small; Payment: GCash; Pickup time: 6:30:00 PM; Return time: 6:30:00 PM', 'https://drive.google.com/open?id=1XaeWPOlh-Tfja3TapS6e6wsSLV9Dcbhy', 'https://drive.google.com/open?id=1ukUlYHu2-hgmPS6vaw3xM7LfpB-YRz0f', 'Pending owner review', '2026-11-19T08:40:14.000Z', '2026-11-19T08:40:14.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_127', 'Rental', 'Maryrose Guinoo', '09653215301', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Others', '2026-11-20', 2, '2026-11-20', '2026-11-22', 'Delivery', '1:30:00 AM', 0, '', '', '', 'FB/IG: Maryrose Dejos; Size: Small; Payment: COD; Pickup time: 1:30:00 AM; Return time: 1:30:00 PM', 'https://drive.google.com/open?id=1cPWP2rtJWdHcRmizELXgeDwSCjiDU4dV', '', 'Pending owner review', '2026-11-19T20:42:14.000Z', '2026-11-19T20:42:14.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_128', 'Rental', 'Ira Molero', '09934950246', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Pink Rodeo', '2026-12-03', 2, '2026-12-03', '2026-12-03', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Ira Molero; Size: Small; Payment: COD; Pickup time: 10:00:00 AM; Return time: 6:00:00 PM', 'https://drive.google.com/open?id=10OuygF4ST4C3cUGXz6riW-tvsxr3J7CH', '', 'Pending owner review', '2026-11-20T08:21:13.000Z', '2026-11-20T08:21:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_132', 'Rental', 'Aliah Lim', '09566421574', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SAKURA (Pink)', '2026-11-28', 2, '2026-11-28', '2026-11-30', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: IG: @aliiyeaaah; Size: Small; Payment: COD; Pickup time: 12:00:00 PM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1duMqMEyJuptOsEg3aP_TVp6_TbbNdwLa', '', 'Pending owner review', '2026-11-20T22:10:22.000Z', '2026-11-20T22:10:22.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_134', 'Rental', 'Louisse Ashly Condrillon', '09956701467', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SERENA (Ice Cream)', '2026-11-22', 1, '2026-11-22', '2026-11-23', 'Delivery', '10:30:00 AM', 0, '', '', '', 'FB/IG: Ashly Condrillon/ @aaashllyyyy; Size: Small; Payment: GCash; Pickup time: 10:30:00 AM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1r_K_5jXfZe5vS9wIxkQPRWcWHGUKjP5r', 'https://drive.google.com/open?id=1TAkL5osv0qs4-dnslEwJbfgtuLEnL0Fh', 'Pending owner review', '2026-11-21T08:06:31.000Z', '2026-11-21T08:06:31.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_135', 'Rental', 'Trexy Jane De La Torre', '09505676710', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Allesia (Cream)', '2026-11-28', 1, '2026-11-28', '2026-11-29', 'Delivery', '6:00:00 AM', 0, '', '', '', 'FB/IG: Trexy Jane Tiongco; Size: Small; Payment: GCash; Pickup time: 6:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1ezasvZN10zXaiI84wWs7tZX9ZArtbar1', '', 'Pending owner review', '2026-11-21T08:49:33.000Z', '2026-11-21T08:49:33.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_136', 'Rental', 'Flores, Althea Danielle G.', '09695070451', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-11-28', 1, '2026-11-28', '2026-11-29', 'Delivery', '6:00:00 AM', 0, '', '', '', 'FB/IG: fb: Althea Danielle Gaviola Flores; Size: Small; Payment: GCash; Pickup time: 6:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1U5v0Ajc4YtCHMLcfS1P0ir7QOI_f1Ltf', '', 'Pending owner review', '2026-11-21T09:00:58.000Z', '2026-11-21T09:00:58.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_139', 'Rental', 'Nenia Lañohan', '09057737841', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-12-03', 1, '2026-12-03', '2026-12-04', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Nenia Tipdas; Size: Medium; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1urVtDmMFnJ3_DPa4zL7HnJt5kjt_5haO', 'https://drive.google.com/open?id=1Mj2J2O7bQN_yB4D5Vz9gNkPAXCCTgfQU', 'Pending owner review', '2026-11-22T23:57:42.000Z', '2026-11-22T23:57:42.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_140', 'Rental', 'Rechielyne Juico Adiva', '09674976090', 'Basak San Nicolas, Cebu city', 'Brown/beige cowgirl set', '2026-11-25', 2, '2026-11-25', '2026-11-27', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Tsi Tsay; Size: Medium; Payment: Bank Transfer; Pickup time: 9:30:00 AM; Return time: 4:30:00 PM', 'https://drive.google.com/open?id=19eNr8bFMnHh708c8XNW4UJ7nFHmGJ3cx', '', 'Pending owner review', '2026-11-23T00:54:39.000Z', '2026-11-23T00:54:39.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_141', 'Rental', 'Venesse aishi sereno', '09602708308', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'I forgot but the pink one', '2026-11-25', 1, '2026-11-25', '2026-11-26', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Aishi amore; Size: Small; Payment: GCash; Pickup time: 1:00:00 PM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1HEaIDFUO7weWpaQ0vU1WRoJCHqxPqSkf', 'https://drive.google.com/open?id=1UO9RUvjdkHC0QIiVRw3DbMNfiykOjgtk', 'Pending owner review', '2026-11-23T03:01:46.000Z', '2026-11-23T03:01:46.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_142', 'Rental', 'Lordy Mae Odchigue', '09456429824', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Eloise (Beige)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: Mimi Odchigue; Size: Small; Payment: Bank Transfer; Pickup time: 9:00:00 AM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1f7ut6eT1bwTE2ebRzCVQ0voPG2aiTjo9', '', 'Pending owner review', '2026-11-23T10:14:33.000Z', '2026-11-23T10:14:33.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_143', 'Rental', 'Nyzel Batobalonos', '09657896992', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Brown Rodeo', '2026-12-15', 1, '2026-12-15', '2026-12-16', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: Nyz Batobalonos; Size: Small; Payment: GCash; Pickup time: 12:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1Sck3lhGLT8fYOt0SgL6qQhOe2Jg2mR65', 'https://drive.google.com/open?id=1Vsh59AdrWmmxLOsckYufdHbqRh3IQsct', 'Pending owner review', '2026-11-24T05:18:43.000Z', '2026-11-24T05:18:43.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_144', 'Rental', 'Je-ann D. Fat', '09269591687', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Blue Rodeo', '2026-12-15', 1, '2026-12-15', '2026-12-16', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: anndftntj; Size: Small; Payment: GCash; Pickup time: 12:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1-DgsOKQDzC-_AmZnuGQf3Gm3-oH_4sPE', 'https://drive.google.com/open?id=1ZMwFPRfQ6N8x2HBkztYrA5gsb-AG3JrM', 'Pending owner review', '2026-11-24T05:18:54.000Z', '2026-11-24T05:18:54.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_148', 'Rental', 'Aliana Ruiz', '09075547370', 'Basak San Nicolas, Cebu city', 'brown rodeo', '2026-11-04', 2, '2026-11-04', '2026-11-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Yana victoria; Size: Small; Payment: COD; Pickup time: 3:00:00 PM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1jo1Tg9iATxGbvQmeDNbn2WcdW3GOgXNQ', '', 'Pending owner review', '2026-11-25T04:49:49.000Z', '2026-11-25T04:49:49.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_149', 'Rental', 'Keigh Trishia Brylle Q. Opingo', '09126138624', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Cow girl outfit', '2026-11-27', 1, '2026-11-27', '2026-11-28', 'Delivery', '6:00:00 PM', 0, '', '', '', 'FB/IG: Keigh Trishia Opingo; Size: Small; Payment: COD; Pickup time: 6:00:00 PM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1jbhEEQc8BZ9QVLPaA1ZIrJ1e7XqGZZc6', '', 'Pending owner review', '2026-11-25T04:57:22.000Z', '2026-11-25T04:57:22.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_151', 'Rental', 'Cassandra Kaye Gajeton', '09957214641', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Coachella Fit', '2026-12-16', 2, '2026-12-16', '2026-12-18', 'Delivery', '8:00:00 PM', 0, '', '', '', 'FB/IG: Casey Gajeton; Size: Medium; Payment: GCash; Pickup time: 8:00:00 PM; Return time: 4:00:00 PM', 'https://drive.google.com/open?id=12qPnL0jssCfjrWxN-dotaDPTdF8sX981', 'https://drive.google.com/open?id=11MEa6QfBhdZn4lNqmg3xtmltYIri4l3S', 'Pending owner review', '2026-11-25T07:39:06.000Z', '2026-11-25T07:39:06.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_152', 'Rental', 'Prencess Clearyle A. Berondo', '09265226879', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Brown Coachella outfit', '2026-12-15', 2, '2026-12-15', '2026-12-17', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Prencess Berondo; Size: Medium; Payment: GCash; Pickup time: 1:00:00 PM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=11k6VTjafb38wM9s9uyjz8ztOzJ388cHE', '', 'Pending owner review', '2026-11-25T10:42:50.000Z', '2026-11-25T10:42:50.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_153', 'Rental', 'Alcels C. Espinosa', '09931795269', 'Basak San Nicolas, Cebu city', 'Eloise (Beige)', '2026-12-05', 2, '2026-12-05', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Espinosa Carde Al; Size: Medium; Payment: Bank Transfer; Pickup time: 8:00:00 AM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1z64LIpxdYBEn_9VEi6UKxqCr3hg0P64b', 'https://drive.google.com/open?id=1ZN7bf7FhOO5oVN5jUtzaYgk5kxUAfbot', 'Pending owner review', '2026-11-25T13:47:13.000Z', '2026-11-25T13:47:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_154', 'Rental', 'Mary Margarette Calinawan', '09612037046', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-12-07', 2, '2026-12-07', '2026-12-07', 'Delivery', '5:30:00 AM', 0, '', '', '', 'FB/IG: Calinawan, Mary Margarette; Size: Medium; Payment: COD; Pickup time: 5:30:00 AM; Return time: 5:30:00 AM', 'https://drive.google.com/open?id=1tDA4UPbvFjcvxRny8yff-O4tywEakmLm', '', 'Pending owner review', '2026-11-26T06:53:00.000Z', '2026-11-26T06:53:00.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_155', 'Rental', 'Lovely Jean Repollo', '09625754055', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Blue rodeo', '2026-12-04', 1, '2026-12-04', '2026-12-05', 'Delivery', '2:00:00 PM', 0, '', '', '', 'FB/IG: Lovely Jean Boudreaux; Size: Small; Payment: COD; Pickup time: 2:00:00 PM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=122lcexCwa7oaje3I0hQXv4ApNN04yJDM', '', 'Pending owner review', '2026-11-26T07:14:30.000Z', '2026-11-26T07:14:30.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_158', 'Rental', 'Geeann Carla Abing', '09497312490', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Amora', '2026-11-27', 1, '2026-11-27', '2026-11-28', 'Delivery', '9:30:00 AM', 0, '', '', '', 'FB/IG: Geeann Carla; Size: Small; Payment: COD; Pickup time: 9:30:00 AM; Return time: 11:00:00 PM', 'https://drive.google.com/open?id=1HvUiz4spJl6yzHTsnck8hrkNHGbaVeBe', '', 'Pending owner review', '2026-11-26T18:32:20.000Z', '2026-11-26T18:32:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_159', 'Rental', 'Abren Niña Ancero', '09945972205', 'Basak San Nicolas, Cebu city', 'Coachella (pink)', '2026-12-16', 2, '2026-12-16', '2026-12-18', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Abren Ancero; Size: Medium; Payment: COD; Pickup time: 7:30:00 PM; Return time: 8:30:00 PM', 'https://drive.google.com/open?id=1hYUoGhUo9xVOGTPo-hVIMbdiKszlQBk1', '', 'Pending owner review', '2026-11-26T20:16:04.000Z', '2026-11-26T20:16:04.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_160', 'Rental', 'Gabon Lovi Kaye', '09945373426', 'Basak San Nicolas, Cebu city', 'Me will visit again next week , it''s either valentina and tung ge fit nako ganiha na cream something..', '2026-12-07', 1, '2026-12-07', '2026-12-08', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Kai Yi; Size: Small; Payment: COD; Pickup time: 8:00:00 AM; Return time: 8:00:00 AM', 'https://drive.google.com/open?id=1r_3lWQdjBveRxyvAgd8lbZ_p35mYscyM', '', 'Pending owner review', '2026-11-26T22:12:42.000Z', '2026-11-26T22:12:42.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_161', 'Rental', 'Trexavera', '09564811244', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-11-29', 1, '2026-11-29', '2026-11-30', 'Delivery', '2:00:00 PM', 0, '', '', '', 'FB/IG: veraabarca; Size: Small; Payment: Bank Transfer; Pickup time: 2:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1SiW_hjJ9uEyTUoqOG6RQx-XNH5bt3ozi', '', 'Pending owner review', '2026-11-26T22:19:15.000Z', '2026-11-26T22:19:15.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_162', 'Rental', 'Jolina Claire Valdehueza', '09302964219', 'Basak San Nicolas, Cebu city, Delivery / Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'blue rodeo', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Valdehueza Jolina Claire; Size: Medium; Payment: COD; Pickup time: 6:30:00 AM; Return time: 5:30:00 PM', 'https://drive.google.com/open?id=1OGgDA4_n3nznZIORm6A823FOq3gdhj5R', '', 'Pending owner review', '2026-11-27T01:08:44.000Z', '2026-11-27T01:08:44.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_163', 'Rental', 'Gemmaica Alfante', '09538542628', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-12-07', 1, '2026-12-07', '2026-12-08', 'Delivery', '5:30:00 AM', 0, '', '', '', 'FB/IG: IG : m4iiluvzu; Size: Medium; Payment: COD; Pickup time: 5:30:00 AM; Return time: 9:30:00 AM', 'https://drive.google.com/open?id=1vvNbkH_FLyxq4MQdMbHS7Hm-iIAffh94', 'https://drive.google.com/open?id=1SC6h16VXEVUFFH6NlzhKHzAFbYcdbD8z', 'Pending owner review', '2026-11-28T02:26:57.000Z', '2026-11-28T02:26:57.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_164', 'Rental', 'Stacy Nicole Apa', '09109989727', 'Basak San Nicolas, Cebu city, Delivery / Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORA', '2026-11-29', 1, '2026-11-29', '2026-11-30', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: fuuuckaccino; Size: Small; Payment: COD; Pickup time: 11:00:00 AM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1cZAq16x93DF1MVS4Grz_TT87a-3cGn6k', '', 'Pending owner review', '2026-11-28T02:50:35.000Z', '2026-11-28T02:50:35.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_165', 'Rental', 'Nicole Suerto', '09928563429', 'Basak San Nicolas, Cebu city', 'ROSELLE (Plum Red)', '2026-12-05', 1, '2026-12-05', '2026-12-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Nicole Abellar Suerto; Size: Medium; Payment: COD; Pickup time: 9:00:00 AM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=1Z2jqQuOgf6RyZe1EM0M7A7Oz-BIAJt6D', '', 'Pending owner review', '2026-11-28T03:22:36.000Z', '2026-11-28T03:22:36.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_166', 'Rental', 'REMA ZINDA A. PAG-ILION', '09944082871', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Coachella outfit', '2026-11-30', 2, '2026-11-30', '2026-12-02', 'Delivery', '4:30:00 PM', 0, '', '', '', 'FB/IG: Rema Pag-ilion; Size: Small; Payment: GCash; Pickup time: 4:30:00 PM; Return time: 4:30:00 PM', 'https://drive.google.com/open?id=1ITCCjnMALxpcyiMsh9pHb9y1zVUJQa-T', '', 'Pending owner review', '2026-11-28T03:48:26.000Z', '2026-11-28T03:48:26.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_167', 'Rental', 'Lourain Pantas', '9977901098', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Amora and Cathaleya', '2026-12-06', 1, '2026-12-06', '2026-12-07', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: elohyuar; Size: Small; Payment: Bank Transfer; Pickup time: 9:00:00 AM; Return time: 9:00:00 AM', 'https://drive.google.com/open?id=1ra12A3enCWXTwBd4l2SfWA-MCiK9UCsv', 'https://drive.google.com/open?id=1TSvq1buY2QB7v0oLWUud99GcAxZVj1H_', 'Pending owner review', '2026-11-28T07:13:00.000Z', '2026-11-28T07:13:00.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_168', 'Rental', 'Ciara Mae Busmeon', '09983167093', 'Basak San Nicolas, Cebu city', 'SERENA (Ice Cream)', '2026-05-12', 31, '2026-05-12', '2026-06-12', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Ciara Mae Busmeon; Size: Small; Payment: COD; Pickup time: 1:00:00 AM; Return time: 1:00:00 AM', 'https://drive.google.com/open?id=1Ml1oVcv1gD9Tuw9bXDk63JWTs_g2s5FC', '', 'Pending owner review', '2026-11-28T08:31:13.000Z', '2026-11-28T08:31:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_170', 'Rental', 'Mary Alexandrhea Magallanes', '09452341432', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-11-30', 1, '2026-11-30', '2026-12-01', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Alexa Magallanes; Size: Small; Payment: GCash; Pickup time: 2:00:00 PM; Return time: 9:00:00 PM', 'https://drive.google.com/open?id=11mtg8EtNmRLKzJwGEagkgXuQIBJH2fDp', 'https://drive.google.com/open?id=1QEiF1a-4YOq_6j4CsRcWyC8Gvvs-_41x', 'Pending owner review', '2026-11-29T03:38:31.000Z', '2026-11-29T03:38:31.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_171', 'Rental', 'Ryza Garcia', '09946674353', 'Basak San Nicolas, Cebu city', 'SAKURA (Pink)', '2026-11-20', 1, '2026-11-20', '2026-11-21', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Ryza Garcia; Size: Small; Payment: GCash; Pickup time: 9:00:00 AM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1Qlgh7h_w8gYUsjYq_F4rrmheAfMRK57o', '', 'Pending owner review', '2026-11-29T20:11:55.000Z', '2026-11-29T20:11:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_172', 'Rental', 'Prece Almanza', '09165286171', 'Basak San Nicolas, Cebu city', 'Rose Petal (with bolero / Filipiniana)', '2026-12-05', 1, '2026-12-05', '2026-12-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: P R E C E; Size: Small; Payment: COD; Pickup time: 11:30:00 AM; Return time: 11:30:00 AM', 'https://drive.google.com/open?id=1lYhBgbKPxLvaykRa6XkBDlKE1C95Uyw1', 'https://drive.google.com/open?id=1J9p9P4FvH1lFACxTtiJl6sG4kXv5s8a6', 'Pending owner review', '2026-11-30T00:43:13.000Z', '2026-11-30T00:43:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_173', 'Rental', 'Jonalyn Bantecil', '09231092509', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SAKURA (Pink)', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: Mesh Bantecil; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 11:00:00 AM', 'https://drive.google.com/open?id=1mLqfmdCozpHCMsSGiiw43iZ-6EyBvx2i', '', 'Pending owner review', '2026-11-30T23:55:55.000Z', '2026-11-30T23:55:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_174', 'Rental', 'Clarice Ann Bondoc', '09770945026', 'Basak San Nicolas, Cebu city', 'Angel (White)', '2026-12-02', 1, '2026-12-02', '2026-12-03', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Clarice Ann; Size: Small; Payment: GCash; Pickup time: 6:30:00 AM; Return time: 9:00:00 AM', 'https://drive.google.com/open?id=1392KXrvHvD4wghVgAzqj08a_sdGYpcjc', '', 'Pending owner review', '2026-12-01T15:11:48.000Z', '2026-12-01T15:11:48.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_175', 'Rental', 'Nicole Sanchez', '09628491830', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SERENA (Ice Cream)', '2026-12-05', 1, '2026-12-05', '2026-12-06', 'Delivery', '7:30:00 AM', 0, '', '', '', 'FB/IG: Co.inle / Nicole Sanchez; Size: Small; Payment: GCash; Pickup time: 7:30:00 AM; Return time: 6:30:00 PM', 'https://drive.google.com/open?id=1bkg21y46HFFobtMCOluzLSQ8W2SduA__', 'https://drive.google.com/open?id=1iJ1-fl_PfdRBvE27VzZa8lstZuTt_-dx', 'Pending owner review', '2026-12-01T19:53:47.000Z', '2026-12-01T19:53:47.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_176', 'Rental', 'Catherine Bebero', '09282326461', 'Basak San Nicolas, Cebu city', 'Brown Rodeo', '2026-12-18', 2, '2026-12-18', '2026-12-20', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Catherine Guzman Bebero; Size: Small; Payment: GCash; Pickup time: 6:00:00 PM; Return time: 6:00:00 PM', 'https://drive.google.com/open?id=1MCfG6oIHMAsC_H2Oi_Jl4lZPTbgxVqQD', 'https://drive.google.com/open?id=1DzfCq9X9SMEGg7bsliiu6bB8IZwVEqws', 'Pending owner review', '2026-12-02T00:17:00.000Z', '2026-12-02T00:17:00.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_179', 'Rental', 'Marriel Samm Arellano', '09750978681', 'Basak San Nicolas, Cebu city', 'Coachella brown', '2026-12-18', 2, '2026-12-18', '2026-12-18', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Marriel Arelllano; Size: Small; Payment: COD; Pickup time: 4:00:00 PM; Return time: 10:30:00 AM', 'https://drive.google.com/open?id=19ehz-VAVPh2cfOxpMNHWJVUuMlcCfk-_', '', 'Pending owner review', '2026-12-02T08:52:15.000Z', '2026-12-02T08:52:15.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_180', 'Rental', 'Marriel Samm Arellano', '09750978671', 'Basak San Nicolas, Cebu city', 'coachella outfit brown', '2026-12-18', 1, '2026-12-18', '2026-12-19', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Marriel Arelano; Size: Small; Payment: COD; Pickup time: 4:00:00 PM; Return time: 7:30:00 PM', 'https://drive.google.com/open?id=1vpU3tfGAG6a-UzpX8aC2Z1-lBXX-N6Lw', '', 'Pending owner review', '2026-12-02T08:54:43.000Z', '2026-12-02T08:54:43.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_181', 'Rental', 'Danessa Vergara', '09667948151', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Belinda', '2026-12-03', 1, '2026-12-03', '2026-12-04', 'Delivery', '10:30:00 AM', 0, '', '', '', 'FB/IG: Dan vergara; Size: Medium; Payment: GCash; Pickup time: 10:30:00 AM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1aaM1CFVUmYieDl22_8a17Tuhks4lp6zL', 'https://drive.google.com/open?id=1kVU6DK6GY3le265JUpxaSN9B2rJ4VH1j', 'Pending owner review', '2026-12-02T10:04:29.000Z', '2026-12-02T10:04:29.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_182', 'Rental', 'Sheal Nicole Escarro', '09771476337', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'SOLENN (sky blue)', '2026-12-09', 1, '2026-12-09', '2026-12-10', 'Delivery', '8:00:00 AM', 0, '', '', '', 'FB/IG: Sheal Nicole; Size: Small; Payment: Bank Transfer; Pickup time: 8:00:00 AM; Return time: 9:00:00 PM', 'https://drive.google.com/open?id=1S_VTfcOSEEVZi6aPSCE8ggv9Nz56nS3q', '', 'Pending owner review', '2026-12-02T20:24:02.000Z', '2026-12-02T20:24:02.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_183', 'Rental', 'Rocelle Ann L. Caberte', '09104945559', 'Basak San Nicolas, Cebu city', 'Amora', '2026-12-05', 1, '2026-12-05', '2026-12-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Rocelle Caberte; Size: Medium; Payment: COD; Pickup time: 2:00:00 PM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=1XzPh99trEqejW79sOIL6RcUqV1bBFLj4', '', 'Pending owner review', '2026-12-03T00:54:50.000Z', '2026-12-03T00:54:50.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_184', 'Rental', 'Daisy Repusar', '09624573143', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-12-06', 1, '2026-12-06', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Daisy Pacada  Repusar; Size: Small; Payment: Bank Transfer; Pickup time: 1:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=14NSz2uMv-DUpYJDl7eHUdPi-ZGBB2GJQ', 'https://drive.google.com/open?id=1UcjW00RB0vhiMbcHDfoj4q8b0nEAJbSc', 'Pending owner review', '2026-12-03T01:22:56.000Z', '2026-12-03T01:22:56.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_185', 'Rental', 'Rhuby Ann Villegas', '09777496484', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'AMORE (Ice cream)', '2026-12-04', 1, '2026-12-04', '2026-12-05', 'Delivery', '8:00:00 AM', 0, '', '', '', 'FB/IG: Rhuby Ann; Payment: COD; Pickup time: 8:00:00 AM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1oXrIVX2FU6F4zPQDQjzh2x4I-PEHfUQz', '', 'Pending owner review', '2026-12-03T08:51:58.000Z', '2026-12-03T08:51:58.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_186', 'Rental', 'Hashie Mae Bendecio', '09605709961', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Celeste Black', '2026-12-04', 3, '2026-12-04', '2026-12-07', 'Delivery', '12:00:00 AM', 0, '', '', '', 'FB/IG: Hashie Mae; Size: Medium; Payment: COD; Pickup time: 12:00:00 AM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1yCaw0xHOQXR1LAkcCI4638e8BNOruzk7', '', 'Pending owner review', '2026-12-03T19:07:26.000Z', '2026-12-03T19:07:26.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_187', 'Rental', 'Marissa Cañares', '09952947520', 'Basak San Nicolas, Cebu city', 'Vienna (Cherry)', '2026-05-12', 31, '2026-05-12', '2026-06-12', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Maris Canares; Size: Small; Payment: COD; Pickup time: 1:00:00 AM; Return time: 4:00:00 AM', 'https://drive.google.com/open?id=1p-zL6-SShc-f7S0MgTNbyijtS2epL2Vo', '', 'Pending owner review', '2026-12-04T04:17:53.000Z', '2026-12-04T04:17:53.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_191', 'Rental', 'Jm Abella', '09993046374', 'Basak San Nicolas, Cebu city, Delivery / Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-12-06', 2, '2026-12-06', '2026-12-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Jèy Em; Size: Medium; Payment: Bank Transfer; Pickup time: 12:00:00 PM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1Dpm3kbaxfdOw2NRzB5pCMajvNUvZPO1z', 'https://drive.google.com/open?id=16fHeLDWOwZfWjYoNogjyrSKqNK915Si6', 'Pending owner review', '2026-12-04T14:20:44.000Z', '2026-12-04T14:20:44.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_193', 'Rental', 'ELAH DELA PEÑA', '09222145147', 'Basak San Nicolas, Cebu city', 'Pink rodeo', '2026-12-05', 1, '2026-12-05', '2026-12-06', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: EL AH OT; Size: Small; Payment: COD; Pickup time: 8:00:00 PM; Return time: 7:30:00 AM', 'https://drive.google.com/open?id=1uIu6Jjnv5byFxcuXintvigfm12n3mh7Y', '', 'Pending owner review', '2026-12-04T18:30:55.000Z', '2026-12-04T18:30:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_195', 'Rental', 'Marriel Samm Arellano', '09750978681', 'Basak San Nicolas, Cebu city', 'COACHELLA BROWN', '2026-12-18', 1, '2026-12-18', '2026-12-19', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Marriel Arellano; Size: Small; Payment: Bank Transfer; Pickup time: 4:00:00 PM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1KGSuObtEbmtJX9ynJ94_Ez3p244J0PQU', '', 'Pending owner review', '2026-12-05T01:19:24.000Z', '2026-12-05T01:19:24.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_196', 'Rental', 'Kharla Kristine C. Bihag', '09429545176', 'Basak San Nicolas, Cebu city, Delivery / Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Soleil (White)', '2026-12-08', 1, '2026-12-08', '2026-12-09', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Kharla Kristine Bihag; Size: Small; Payment: Bank Transfer; Pickup time: 11:00:00 AM; Return time: 10:30:00 AM', 'https://drive.google.com/open?id=1Suh1Hu64T_sxKuwjIxJ5pwtZXvHNHFwq', 'https://drive.google.com/open?id=14qddj-zgbNnBTr_QNHM3mDzwpoioskVb', 'Pending owner review', '2026-12-05T02:59:49.000Z', '2026-12-05T02:59:49.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_200', 'Rental', 'vanessa paraiso', '09454354009', 'Basak San Nicolas, Cebu city', 'Vienna (Cherry)', '2026-12-06', 1, '2026-12-06', '2026-12-07', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: vee paraiso; Size: Small; Payment: COD; Pickup time: 5:00:00 PM; Return time: 3:00:00 PM', 'https://drive.google.com/open?id=1WS3rL7YyOvBZPJVaseSTYUon855__aq4', '', 'Pending owner review', '2026-12-05T19:53:13.000Z', '2026-12-05T19:53:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_201', 'Rental', 'Jema Dimacali', '09289148940', 'Basak San Nicolas, Cebu city', 'Ashley', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Jemabels; Size: Small; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1k8XVm9q6fEj49f4HHn2MTnqKM2v1q0zP', 'https://drive.google.com/open?id=1bE2ukNe_YCWi4wSNKAWVVlpXWtT1dRpp', 'Pending owner review', '2026-12-05T22:39:19.000Z', '2026-12-05T22:39:19.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_202', 'Rental', 'Blaire Frances Tejano', '09289369775', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-12-20', 1, '2026-12-20', '2026-12-21', 'Delivery', '2:00:00 PM', 0, '', '', '', 'FB/IG: Blaire Frances; Size: Medium; Payment: Bank Transfer; Pickup time: 2:00:00 PM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1rlyASmU2kyjpZvngEhRz-Z8fYBKUBB2I', 'https://drive.google.com/open?id=1Qz0c8caVfHrG1ydPJZLFgNv40DpuwdAN', 'Pending owner review', '2026-12-06T00:10:13.000Z', '2026-12-06T00:10:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_203', 'Rental', 'Zyma Lucido', '09208805346', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-12-06', 1, '2026-12-06', '2026-12-07', 'Delivery', '5:00:00 PM', 0, '', '', '', 'FB/IG: Zyma Alyssa Nicole Lucido; Size: Small; Payment: COD; Pickup time: 5:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1MUVAVUCfMBFWKgiG5DSRAl7jlr-bQhvu', '', 'Pending owner review', '2026-12-06T00:40:55.000Z', '2026-12-06T00:40:55.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_204', 'Rental', 'Princess Jade Arellano', '09297633389', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Amora (Black)', '2026-12-08', 1, '2026-12-08', '2026-12-09', 'Delivery', '3:00:00 PM', 0, '', '', '', 'FB/IG: Xiv Jade; Size: Small; Payment: GCash; Pickup time: 3:00:00 PM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1402e17if5ulZ78iq2OrsROl1Db4R3ZST', 'https://drive.google.com/open?id=1C87roMwcuS0a3fNLYgLEWRhMSf2w6uCY', 'Pending owner review', '2026-12-07T03:49:48.000Z', '2026-12-07T03:49:48.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_205', 'Rental', 'Whenvyn Janee', '09816642770', 'Basak San Nicolas, Cebu city', 'ROSE (Pink)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Whenvyn Janee Badayos; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 4:00:00 PM', 'https://drive.google.com/open?id=1jG9o_nSiksNoAbnJqWp9hCgvD75JtzT2', '', 'Pending owner review', '2026-12-07T05:38:13.000Z', '2026-12-07T05:38:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_206', 'Rental', 'Whenvyn Janee', '09816642770', 'Basak San Nicolas, Cebu city', 'ashley (white)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Whenvyn Janee Badayos; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 4:00:00 AM', 'https://drive.google.com/open?id=1GafhmY29AaAfcWcXwfKbNHknjgwE9mKj', '', 'Pending owner review', '2026-12-07T05:41:38.000Z', '2026-12-07T05:41:38.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_207', 'Rental', 'Shiela Mae Bongado', '09243227710', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'cowgirl pink', '2026-12-11', 1, '2026-12-11', '2026-12-12', 'Delivery', '9:40:00 AM', 0, '', '', '', 'FB/IG: Ella Loque; Size: Medium; Payment: Bank Transfer; Pickup time: 9:40:00 AM; Return time: 11:00:00 AM', 'https://drive.google.com/open?id=197mNYcTfxlWPoqCBUrw7t8hZgXHKrTbX', 'https://drive.google.com/open?id=15HXTAC66xq8HtpjPyPJDWXDxD04Ks0Hv', 'Pending owner review', '2026-12-07T08:12:48.000Z', '2026-12-07T08:12:48.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_209', 'Rental', 'Ryza Mae Ocenar', '09263682752/09518212951', 'Basak San Nicolas, Cebu city', 'Angel Filipiniana', '2027-01-09', 2, '2027-01-09', '2027-01-11', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: RM Ocenar/official.aysa03; Size: Small; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1Xr_G26u63WEQl7D09EenBbIDVMQwrfXP', 'https://drive.google.com/open?id=1ImnSG1cDU5-P6iUP6pi6SeLxP9DjtJ_Z', 'Pending owner review', '2026-12-07T21:40:18.000Z', '2026-12-07T21:40:18.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_210', 'Rental', 'Timario, Jamaica V.', '09752463932', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Aurelia (Ice Cream) & Midnight (Black)', '2026-12-16', 1, '2026-12-16', '2026-12-17', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Micae; Size: Small; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1TdbAIoidbpkSL8WEzDp7e-hH9SRlg8C4', 'https://drive.google.com/open?id=173K-WWbcHF4ZLiSrwb9I_mR5r8R-Nb5m', 'Pending owner review', '2026-12-08T00:48:04.000Z', '2026-12-08T00:48:04.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_211', 'Rental', 'Rica Mae Gonesto', '09473760081', 'Basak San Nicolas, Cebu city', 'Angel (White)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Rica Casas Go/ _ricsgo; Size: Small; Payment: COD; Pickup time: 12:00:00 AM; Return time: 4:00:00 PM', 'https://drive.google.com/open?id=1TgxOB5Ki4sti45QCBqgqeBiB4jHr7x-t', '', 'Pending owner review', '2026-12-08T01:09:54.000Z', '2026-12-08T01:09:54.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_212', 'Rental', 'Fresie Aldonza', '09760122430', 'Basak San Nicolas, Cebu city', 'Serena (red)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: fresiealdonza; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 11:00:00 AM', 'https://drive.google.com/open?id=1r6DZwy8kE2SSHmkP_DFiG4VzSMHJ4Hzc', 'https://drive.google.com/open?id=1JSENE2BswC8V590akb1HZvipWKGFsMSc', 'Pending owner review', '2026-12-08T02:15:17.000Z', '2026-12-08T02:15:17.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_213', 'Rental', 'Joanna Nicole Libarnes', '09760316723', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ROSELLE (Plum Red)', '2026-12-09', 2, '2026-12-09', '2026-12-11', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: Nicole Melendres Libarnes; Size: Small; Payment: GCash; Pickup time: 12:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1TYYCnB8As7fOO6f5ql-aKGUiY-1v7hVa', 'https://drive.google.com/open?id=10KKTXhmwvvNlg7Kz2Jzg-gLKqz6fMJ8W', 'Pending owner review', '2026-12-08T07:59:38.000Z', '2026-12-08T07:59:38.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_214', 'Rental', 'Giramy Sabado', '09457019679', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-12-09', 1, '2026-12-09', '2026-12-10', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Giramy Diamante; Size: Small; Payment: GCash; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1ybESvWl2Ap6-F2T4qOUM7ICqGHkEmhry', '', 'Pending owner review', '2026-12-08T08:02:27.000Z', '2026-12-08T08:02:27.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_216', 'Rental', 'Charity Fe Yongco', '09996725407 / 09604796542', 'Basak San Nicolas, Cebu city', 'SERENA (Ice Cream)', '2026-12-18', 2, '2026-12-18', '2026-12-20', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: @sariteey; Size: Small; Payment: COD; Pickup time: 6:00:00 AM; Return time: 9:00:00 AM', 'https://drive.google.com/open?id=11fcc7E2JTIbXVYdH_Asi5QNTrw0usL7g', 'https://drive.google.com/open?id=122N5_3A7yNshb-ma96wc1blXmeD03luf', 'Pending owner review', '2026-12-08T09:04:07.000Z', '2026-12-08T09:04:07.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_217', 'Rental', 'Faith N. Tolorio', '09924844770', 'Basak San Nicolas, Cebu city', 'SERENA (Ice Cream)', '2026-12-09', 1, '2026-12-09', '2026-12-10', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Faith Tolorio; Size: Medium; Payment: GCash; Pickup time: 12:30:00 AM; Return time: 2:30:00 PM', 'https://drive.google.com/open?id=1A661XPJEK-W_9FyHNaUoBEZIBrXHYoU5', 'https://drive.google.com/open?id=1WR60YLoof85MnHLutXGGM1uf7iKuUZW8', 'Pending owner review', '2026-12-08T09:32:28.000Z', '2026-12-08T09:32:28.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_218', 'Rental', 'Ruthchel Apostol', '09610758486', 'Basak San Nicolas, Cebu city', 'SERENA (Ice Cream)', '2026-12-10', 1, '2026-12-10', '2026-12-11', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Ruthchel Apostol; Size: Medium; Payment: COD; Pickup time: 12:00:00 PM; Return time: 11:00:00 PM', 'https://drive.google.com/open?id=1WR_uq6wG-KP5CBRHfOT89YhK3XPkZtqi', '', 'Pending owner review', '2026-12-08T10:47:17.000Z', '2026-12-08T10:47:17.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_220', 'Rental', 'Klaire Patalinghug', '09632126558', 'Basak San Nicolas, Cebu city', 'Celeste (black with silver)', '2026-12-10', 1, '2026-12-10', '2026-12-11', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: FB: Klaire Patalinghug; Size: Small; Payment: COD; Pickup time: 1:40:00 PM; Return time: 12:30:00 PM', 'https://drive.google.com/open?id=1WfVmmmqQRO0Jwy5C3HpejG_DZexjsSOb', '', 'Pending owner review', '2026-12-08T21:49:01.000Z', '2026-12-08T21:49:01.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_221', 'Rental', 'JHEA LAGMAY MEBRANO', '09317489103', 'Basak San Nicolas, Cebu city', 'ROSELLE (Plum Red)', '2026-12-19', 1, '2026-12-19', '2026-12-20', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Jhea Lagmay Mebrano; Size: Medium; Payment: GCash; Pickup time: 7:00:00 AM; Return time: 7:00:00 PM', 'https://drive.google.com/open?id=1kODof4UZcyyEPUz8e8FlT-2JKVbyjr3G', '', 'Pending owner review', '2026-12-08T23:51:41.000Z', '2026-12-08T23:51:41.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_223', 'Rental', 'Sheninne Chavez', '09333968806', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'ROSELLE (Plum Red)', '2026-12-10', 2, '2026-12-10', '2026-12-12', 'Delivery', '1:00:00 PM', 0, '', '', '', 'FB/IG: Sheninne Chavez/@sheninnee; Size: Small; Payment: Bank Transfer; Pickup time: 1:00:00 PM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=14EkxL2TpOgeNWIbBHe5zYGs956imovB2', 'https://drive.google.com/open?id=1Snk4F2n8N9Yu74viM5xBTVPTVKlc0dBa', 'Pending owner review', '2026-12-09T06:18:16.000Z', '2026-12-09T06:18:16.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_224', 'Rental', 'Mary Chyle Radaza', '09458749551', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Pink Cowgirl', '2026-12-10', 1, '2026-12-10', '2026-12-11', 'Delivery', '12:00:00 PM', 0, '', '', '', 'FB/IG: Mary Chyle; Size: Medium; Payment: Bank Transfer; Pickup time: 12:00:00 PM; Return time: 10:30:00 AM', 'https://drive.google.com/open?id=1WEDqRw4cPKWFLzxHooqMUByQGgtJhAPv', '', 'Pending owner review', '2026-12-09T06:38:18.000Z', '2026-12-09T06:38:18.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_225', 'Rental', 'Aliana Binerba', '09532483427', 'Basak San Nicolas, Cebu city, Delivery / Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Aliana', '2026-12-10', 1, '2026-12-10', '2026-12-11', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Alieana Binerba; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1PDYd4XaKl4rLHqdj-8euaPEkFfFi2Hd5', '', 'Pending owner review', '2026-12-09T07:07:20.000Z', '2026-12-09T07:07:20.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_227', 'Rental', 'Lensey Jaluag', '09563568772', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Belinda', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '9:30:00 AM', 0, '', '', '', 'FB/IG: Lensey Jaluag; Size: Small; Payment: GCash; Pickup time: 9:30:00 AM; Return time: 2:30:00 PM', 'https://drive.google.com/open?id=1D6wApq1yR6M3FBpKuoG0tY4yI3B3bAmy', 'https://drive.google.com/open?id=1vYOxbz27LZGJM20vpph2aJt1iJnjba8z', 'Pending owner review', '2026-12-09T07:43:29.000Z', '2026-12-09T07:43:29.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_229', 'Rental', 'Christina Lor', '09630624529', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel with bolero', '2026-12-20', 2, '2026-12-20', '2026-12-22', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Christina Lor; Size: Small; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 10:00:00 AM', 'https://drive.google.com/open?id=1k8K900A8bkPckQRik_pxGlcbvcsNLop6', 'https://drive.google.com/open?id=1jccl5uikph-jfhVlLKyE-3h4RLfMqIQf', 'Pending owner review', '2026-12-09T13:14:33.000Z', '2026-12-09T13:14:33.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_231', 'Rental', 'Kathlene Mae Dairo', '09935521292', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-12-11', 1, '2026-12-11', '2026-12-12', 'Delivery', '5:00:00 PM', 0, '', '', '', 'FB/IG: Kathlene Mae Dairo/@kathlenedairo; Size: Small; Payment: GCash; Pickup time: 5:00:00 PM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1GJv6ceAIT_gpWRELtw1S6LAsVJAcfW6U', 'https://drive.google.com/open?id=1Bi9bimZCJoX_G9qGo_2AwTHB-OuGMajz', 'Pending owner review', '2026-12-09T22:15:06.000Z', '2026-12-09T22:15:06.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_233', 'Rental', 'ABANID CHIO', '09124750177', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Blue Rodeo', '2026-12-17', 2, '2026-12-17', '2026-12-19', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: Chio Abanid; Size: Small; Payment: COD; Pickup time: 9:00:00 AM; Return time: 8:00:00 AM', 'https://drive.google.com/open?id=1kKTyCBfBrZxg3t5BChzJ1h7Dur4RZReT', 'https://drive.google.com/open?id=1VPcPY3qc321s9egj69Ae2mR866d7eMHD', 'Pending owner review', '2026-12-10T03:47:33.000Z', '2026-12-10T03:47:33.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_234', 'Rental', 'Joy Revines Ybañez', '09087258942', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Cathaleya (Burgundy)', '2026-12-18', 2, '2026-12-18', '2026-12-20', 'Delivery', '4:30:00 PM', 0, '', '', '', 'FB/IG: Bajoy Ybañez; Size: Small; Payment: GCash; Pickup time: 4:30:00 PM; Return time: 12:00:00 PM', 'https://drive.google.com/open?id=1_GTRwGxcrn_bMnHNxDbr7rwheFlV0_qZ', '', 'Pending owner review', '2026-12-10T06:53:22.000Z', '2026-12-10T06:53:22.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_235', 'Rental', 'Reneth Corado', '09911906313', 'Basak San Nicolas, Cebu city', 'Cathaleya (Burgundy)', '2026-12-10', 3, '2026-12-10', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Reneth Corado; Size: Small; Payment: GCash; Pickup time: 9:10:00 PM; Return time: 6:30:00 PM', 'https://drive.google.com/open?id=1dRajUegxDbbdkkytWy2MNQhgW6_vLHJB', 'https://drive.google.com/open?id=1pmkwdHDUSA-eaYDWwZVFzLV3oYgZuW_q', 'Pending owner review', '2026-12-10T07:29:18.000Z', '2026-12-10T07:29:18.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_237', 'Rental', 'Crisheen Gil Masong', '09695327955', 'Basak San Nicolas, Cebu city', 'KIANA(Black)', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Crisheen Gil; Size: Small; Payment: GCash; Pickup time: 9:00:00 AM; Return time: 8:00:00 PM', 'https://drive.google.com/open?id=1TzeyLPh7EjTkFxFjXSRI6N4X7pAiCncS', 'https://drive.google.com/open?id=1C0e3XPZspEgHg-o4bABtML0h2rIBnVZD', 'Pending owner review', '2026-12-10T07:58:22.000Z', '2026-12-10T07:58:22.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_238', 'Rental', 'Trisha Mae Dela Cruz', '09524699159', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Soleil (White)', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '10:00:00 AM', 0, '', '', '', 'FB/IG: Trisha Dela Cruz; Size: Small; Payment: Bank Transfer; Pickup time: 10:00:00 AM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=1Rf8amjSizskmVgPQl6-PcY4z9L37NpIZ', 'https://drive.google.com/open?id=1uoDrt70IJ0C1reJ1YK0Bq9blbINcCFR1', 'Pending owner review', '2026-12-10T08:23:21.000Z', '2026-12-10T08:23:21.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_239', 'Rental', 'Cristal Jane L. Bontilao', '09563968086', 'Basak San Nicolas, Cebu city', 'AMORE (Ice cream)', '2026-12-13', 2, '2026-12-13', '2026-12-13', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Cristal Jane L. Bontilao; Size: Small; Payment: COD; Pickup time: 1:00:00 PM; Return time: 1:00:00 PM', 'https://drive.google.com/open?id=1Mlc888bQftXBODTQOG0d34_M1VQSYXSf', '', 'Pending owner review', '2026-12-11T04:01:48.000Z', '2026-12-11T04:01:48.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_240', 'Rental', 'Via Le Apawan', '09498756794', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'MIDNIGHT (Black)', '2026-12-20', 1, '2026-12-20', '2026-12-21', 'Delivery', '2:00:00 PM', 0, '', '', '', 'FB/IG: Viang Le Sumile Apawan; Size: Medium; Payment: GCash; Pickup time: 2:00:00 PM; Return time: 2:00:00 PM', 'https://drive.google.com/open?id=1XbDQ3C0uOzTv7Rt8eJyGG_9Mno4QRq02', 'https://drive.google.com/open?id=16goih7nOZzsrqXZDgRCgsuqV2bT6LyUx', 'Pending owner review', '2026-12-11T04:25:03.000Z', '2026-12-11T04:25:03.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_241', 'Rental', 'Cyra Denise Lucero', '09762807267', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Celeste black', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '9:00:00 AM', 0, '', '', '', 'FB/IG: Cyra Denise; Size: Small; Payment: Bank Transfer; Pickup time: 9:00:00 AM; Return time: 5:00:00 PM', 'https://drive.google.com/open?id=1JjG5ExXH6CEKcs1Dp0PzvXQZkOk74RVP', '', 'Pending owner review', '2026-12-11T06:36:16.000Z', '2026-12-11T06:36:16.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_242', 'Rental', 'Shyrah Pareja', '09603137205', 'Basak San Nicolas, Cebu city', 'AMORE (Ice cream)', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Shay Pk; Size: Small; Payment: GCash; Pickup time: 6:00:00 PM; Return time: 11:59:00 PM', 'https://drive.google.com/open?id=144Vdz7rt18gJszOVgTj74L1h7ejdKNra', '', 'Pending owner review', '2026-12-11T06:55:58.000Z', '2026-12-11T06:55:58.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_244', 'Rental', 'Trexie Daclan', '09318472271', 'Basak San Nicolas, Cebu city', 'Celeste (White)', '2026-12-12', 2, '2026-12-12', '2026-12-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Daclan trexie; Size: Medium; Payment: COD; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1T51hSZjRXd6jZizg9jFTIxcjqykcZcxP', '', 'Pending owner review', '2026-12-11T19:29:16.000Z', '2026-12-11T19:29:16.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_245', 'Rental', 'Trexie Daclan', '09318472271', 'Basak San Nicolas, Cebu city', 'Allesia (Cream)', '2026-12-12', 2, '2026-12-12', '2026-12-14', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Daclan trexie; Size: Small; Payment: COD; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1LpuLGnoIYwpSN1W6mbxVO-kNSs0TsRtJ', '', 'Pending owner review', '2026-12-11T19:41:13.000Z', '2026-12-11T19:41:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_246', 'Rental', 'Kilsey Javier', 'Female', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Amora', '2026-12-12', 1, '2026-12-12', '2026-12-13', 'Delivery', '3:00 PM', 0, '', '', '', 'FB/IG: Deymmdeannielle; Size: Small; Payment: GCash; Pickup time: 3:00 PM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1mfyKFELRCCR3kLQS_LPkPBcGfkyveAKQ', '', 'Pending owner review', '2026-12-11T20:35:15.000Z', '2026-12-11T20:35:15.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_247', 'Rental', 'Marie Cris Cabanada', '09762980361', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'Angel (White)', '2026-12-19', 1, '2026-12-19', '2026-12-20', 'Delivery', '11:00 AM', 0, '', '', '', 'FB/IG: Marie Cris Cabanada; Size: Small; Payment: GCash; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1eCkXHxd4CJCAWYkqr6s1e4bq_yWkftWp', '', 'Pending owner review', '2026-12-11T21:41:58.000Z', '2026-12-11T21:41:58.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_248', 'Rental', 'Cherish Jane Canomon', '09958414332', 'Basak San Nicolas, Cebu city', 'Brown Rodeo', '2026-12-20', 2, '2026-12-20', '2026-12-22', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Cherish Jane; Size: Small; Payment: GCash; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1-I0nZx6DuzoY1rCrll1Aa_VBLw2wUD0l', 'https://drive.google.com/open?id=1WEzWUYaSpKMG53PXjGhbJkhw6gClTL6N', 'Pending owner review', '2026-12-12T00:58:26.000Z', '2026-12-12T00:58:26.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_249', 'Rental', 'Rhoda Miscka Portarcos', '09771652696', 'Basak San Nicolas, Cebu city', 'Angel (White)', '2026-12-14', 1, '2026-12-14', '2026-12-15', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Rhoda Miscka Portarcos; Size: Small; Payment: GCash; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1F8HpVTGjB38C6yYs1GWFmocubojYrkJe', '', 'Pending owner review', '2026-12-12T09:07:13.000Z', '2026-12-12T09:07:13.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_250', 'Rental', 'Sarah Jane A Bacalso', '09453907487', 'Basak San Nicolas, Cebu city', 'Vienna (Cherry)', '2026-12-14', 1, '2026-12-14', '2026-12-15', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Sarah Janee; Size: Small; Payment: GCash; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1ioB3HG3RHA1MOoy0bscYUX7Zjgg0W84B', '', 'Pending owner review', '2026-12-12T09:16:34.000Z', '2026-12-12T09:16:34.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_251', 'Rental', 'Marycris Adwan', '09606085205', 'Nature Fresh Purified Drinking Water Cabreros St. (Maxim)', 'White dress', '2026-12-13', 1, '2026-12-13', '2026-12-14', 'Delivery', '11:00 AM', 0, '', '', '', 'FB/IG: Adwan Marycris; Size: Medium; Payment: Bank Transfer; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=1CMU3WbrradmsIEqjD47mz9daAEGsN7um', 'https://drive.google.com/open?id=1Mb6hREyDv01bcNRYqX50rrRXciAV_ESq', 'Pending owner review', '2026-12-12T22:49:29.000Z', '2026-12-12T22:49:29.000Z');
INSERT OR IGNORE INTO bookings
  (id, type, name, phone, address, dress, pickupDate, duration, eventDate, returnDate,
   fulfillment, deliveryTime, fittingRequested, fittingDate, fittingTime, fittingDresses,
   notes, validIdExternalUrl, paymentProofExternalUrl, status, createdAt, updatedAt)
VALUES ('formresp_252', 'Rental', 'Whayne Angelica Nacua', '09167621000', 'Basak San Nicolas, Cebu city', 'Zaria (Cherry)', '2026-12-17', 1, '2026-12-17', '2026-12-18', 'Pickup', 'Customer pickup', 0, '', '', '', 'FB/IG: Whayne Angelica Nacua; Size: Small; Payment: GCash; Pickup time: 11:00 AM; Return time: 4:00 PM', 'https://drive.google.com/open?id=16WhzhsvYI_UyJ9UZiRrZHazTl90hNDtN', 'https://drive.google.com/open?id=1vwA3y9AR7E0oZR6HJzjVylT8MWbAXGpl', 'Pending owner review', '2026-12-13T10:04:52.000Z', '2026-12-13T10:04:52.000Z');
