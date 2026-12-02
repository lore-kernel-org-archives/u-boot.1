Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B73606A322
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 04:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kXrVXrhM;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=i6/spFvh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 09A1980E0B;
	Wed,  2 Dec 2026 04:39:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 43c4TkUootcq; Wed,  2 Dec 2026 04:39:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C934580E5F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796186393;
	b=ZVb1cibAWgH2swj47lPYpmxE8s1SWavF0KMDCBkmj0oo1f//vX32WT2AViae51vRT/Oa
	 3oYG1icef0ZM7PA1I3JP0P/yXKSTFnbrUbr2Cow24MjRe5GU1HdjjUuHWWHn1ZMPB9TTK
	 Hm9qoybmU0bFHworCZmWnCbsWMdZRKhrssbYa7RHHFfOv4u54iHphigQhVAVmXXCzDWeK
	 4Zi+LalTie/eBnJEqbA0TM6v150Bk39eA17D07gzuXR9BQ0hAlPgvp0p8n38TkZXttWcA
	 hpleXqG+ct+XKVnfZcRJtVapiuJXsxqQQ7I4swK9JzdLcBAoSY45HYkxmVHGgkwnafQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796186393;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:Received:Received:Received:From:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nzy1bXytelgH96bt+GrLdO8XPiuF3AFpnMD9XTai/1E=;
	b=Lhr7Kgijqo1EyYvkZugaSn1ys8drPR5frjFs6hxtYRaC4sK3XUEgLigJOJT7AAMY7+Zi
	 gEyEAb/+VqidAACC8l/wApxpTc4GOlKeQsLkylqunU3VUzmLXHopVv9VOuUFjJl6z5+6y
	 wGV8vgGfLnIFUhTiK95b1mIU5ZnkG2zYuUChos8NwZNAzRhwRy6Jk4jLuUpvUCT+vvo26
	 PSQUfcPwEz6IvuAwso16VxeorneEOk6yCgF+Jp9xHNqE5Wg06p581hwoNOYFOh/Dfdvsj
	 Q4zw2mh0FeJ36BGJEHrLtWEWB/VtRhlCMSkBQ3Noy/qoRaDehA/qYmxwDOD5gVuHBjA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796186392;
	bh=nzy1bXytelgH96bt+GrLdO8XPiuF3AFpnMD9XTai/1E=;
	h=From:Subject:Date:To:CC:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kXrVXrhMgkFB2d66udmzzv8KRPid8NH/h25Qq09XFSTzrQzK2mzKJHSRk8sYlxklj
	 80iBL5yn/G5DG7SrKu8JsdBF8ZFznQmA3PL+HHk5G0BOO1bHCCGns5XwwMZPyI10p1
	 zqrqxjdEonYDGGumlzotW2RpK6iz/e6gnyeo9iJtRJ9rvVMaRqqhXMlKSyyoGoYXoA
	 16NeSD5aGolyhkIggifpgPJM5xUFcjeADWVbCRAlp1LqyXXlFVelGeWwKG96rmO0bi
	 3Ns51ZR7bj+hM31QGtM4jmniUufPQHSZYSYzuj5+7qnMOobcP5EZEvUQ9SJPJyIkf1
	 VhriTSisdVhzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C934580E5F;
	Wed,  2 Dec 2026 04:39:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EE1C2BD
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:39:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 23C3B400D5
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPnrBTdqFJLc for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 04:39:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org ADB1540082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=67.231.148.174
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=67.231.148.174;
 helo=mx0b-0016f401.pphosted.com;
 envelope-from=prvs=379682907d=akashn@marvell.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=marvell.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com
 header.a=rsa-sha256 header.s=pfpt0220 header.b=i6/spFvh
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com
 [67.231.148.174])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ADB1540082
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 04:39:48 +0000 (UTC)
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
 by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B22ww2f1377321; Tue, 1 Dec 2026 20:39:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=pfpt0220; bh=nzy1bXytelgH96bt+GrLdO8
 XPiuF3AFpnMD9XTai/1E=; b=i6/spFvhMsV4DNDt3S/9hqx/J/ZQ8p5lUlcConM
 11gC68ARDIz8+i0LjtxSq1n6K+eGXpSU3wM00WkS4yWde0Ls1xr6ug0yyYRTIa9p
 2IDDJ04hCshHNy1JZcCJN0uvs2d6aE0o+DLS29vnsGbWMx5Zx1mQ6u5wMUtsdnUx
 jjU3wejJzYHQqrNTGQAQThp6dAFaAtF4u9kSGQEdkDxWKvKuIGA7j7YEh6PZ4x0M
 PjCQN1OIw9bTss0d4zjYyKAu9pvdwmUV6ZQ67YMqbFI7XOGpixNnyMWPjiKa9Rkf
 3Mh1MiFs22np0OaZrU5J2E4rB4OmWdSIuTsgWoAvsGLqAYA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
 by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4ja74mh8gc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 01 Dec 2026 20:39:37 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Tue, 1 Dec 2026 20:39:35 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Tue, 1 Dec 2026 20:39:35 -0800
Received: from [127.0.1.1] (unknown [10.29.36.146])
 by maili.marvell.com (Postfix) with ESMTP id 8CBE63F7068;
 Tue,  1 Dec 2026 20:39:30 -0800 (PST)
From: Akash Nair <akashn@marvell.com>
Subject: [PATCH RFC 0/2] net: dwc_eth_xgmac: add Marvell MP201 glue
Date: Wed, 2 Dec 2026 04:39:28 +0000
Message-ID: <20261202-rfc-mp201-mac-v1-0-7a6be718f52d@marvell.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAChD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNj3aK0ZN3cAiMDQ93cxGTdxLREI5MUU8ukRJNkJaCegqLUtMwKsHn
 RSkFuzkqxEMHi0qSs1OQSkElKtbUAcMwPy3YAAAA=
X-Change-ID: 20261123-rfc-mp201-mac-afa24d59ba4c
To: <u-boot@lists.u-boot-project.org>
CC: Boon Khai Ng <boon.khai.ng@altera.com>, Jerome Forissier
 <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, David Lechner
 <dlechner@baylibre.com>, Julien Stephan <jstephan@baylibre.com>,
 Johan Jonker <jbx6244@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>, "Maxime
 Chevallier" <maxime.chevallier@bootlin.com>,
 Akash Nair <akashn@marvell.com>,
 Abishake Sivasanmugam <asivasanmuga@marvell.com>, Ratheesh Kannoth
 <rkannoth@marvell.com>, Naveen Mamindlapalli <naveenm@marvell.com>,
 Alice Guo <alice.guo@oss.nxp.com>, Marek Vasut <marek.vasut@mailbox.org>,
 "Peter Robinson" <pbrobinson@gmail.com>, Simon Glass <sjg@chromium.org>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: vcL9UkG-d3gyIC_QlHZS70lWeXq2Cyiw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX5uDtKEXphdge
 dVfRA2hyW1dLPbyMVOba4oDblR7fufrGMe3kgPE+I2pkuYGUARG7cMcrAYtSlrqbJ8owBc43L5w
 KZNGlyEL7EcrPKsITlCHCHytYyzXoho=
X-Proofpoint-ORIG-GUID: vcL9UkG-d3gyIC_QlHZS70lWeXq2Cyiw
X-Authority-Analysis: v=2.4 cv=etJKXYpX c=1 sm=1 tr=0 ts=6b0fa109 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=l0iWHRpgs5sLHlkKQ1IR:22 a=EAYMVhzMl8SCOHhVQcBL:22 a=VwQbUJbxAAAA:8
 a=M5GUcnROAAAA:8 a=wU17CaXen7gWDvzkO2YA:9 a=QEXdDO2ut3YA:10
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAxNyBTYWx0ZWRfX/SOaM4OHWPg+
 voAH4CWkQLOSZQncdoFyaHjnyfCVKDaNd84c7fPhHq8B1b5ZjqktJ4eIy8nn6outLTa8g/T9ScZ
 E1/HcYvGRWjBnfe2nrbthrgmhKZhNf4e61gnduekwjlJO4C6fLFwCrviJgQHRKjS99/9Mu1XVk4
 iZssOQOjVAWVWWh3Xu5UhFkY5GWEa+1qd2JbKYkpnPliLJlvykxe9PPCAFUqEj4iSevw+mfEXO9
 SkhVRjDRmaaljc2uaOXMN/z4ZXB4FaO6u32p2kjmL44klsryNDpFlX3e7uxiDqREGjJRwdgEQDB
 WYMZAKvDbHqiV4K2IQjnMXNMlOEjNf51HfFqxZM0gpw/9gHJUe9foz6YpTF1rRgHrYBcpbBkmrY
 FQXUO12zT7EoU6j0ocmMPUHE0C7Vh5qJ7NlAMzWdwdb40Mh6el34136yuM7zFa6zzOp+EQfAhuB
 gpww2p78bUGKEbsmzAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This RFC adds platform glue for the Synopsys DWC XGMAC as integrated in
the Ethernet subsystem of the Marvell MP201. It is the first user of
the PCS uclass and of the DW XPCS driver posted in:

  [RFC PATCH v2 0/2] net: pcs: Add generic PCS interface and Synopsys
  DW XPCS driver
  https://lore.kernel.org/u-boot/20261201-rfc-net-pcs-driver-v2-0-dba7cb0bf4a3@marvell.com/

This series is based on top of that one and does not build without it.
I would like feedback on how the glue is split from the generic XGMAC
driver, on how the link is brought up through the PCS uclass, and on
the way the SerDes is handled.

Background
----------
On the MP201 each Ethernet port has an XGMAC that is connected on-chip
to a Synopsys XPCS and to a COMPHY SerDes lane. There is no MDIO bus
for the link. A MISC register file shared by the four ports selects
the clock mode and reports the state of the XPCS.

What is in the series
---------------------
1/2 net: dwc_eth_xgmac: add the MP201 config
    Add the MP201 compatible to xgmac_ids[].
2/2 net: dwc_eth_xgmac: add Marvell MP201 glue
    dwc_eth_xgmac_mp201.c, which hooks into struct xgmac_ops, and
    mp201-smc.c, which controls the SerDes through SMC calls.

Block diagram
-------------
                 +-------------------------------------+
                 |             MP201 SoC               |
                 |                                     |
  U-Boot         |   +-------+   +--------+   +------+ |
  dwc_eth_xgmac  |   | XGMAC |-->| XPCS   |-->|COMPHY|-+--> SFP / PHY
  + MP201 glue   |   | (MAC) |   | (PCS)  |   |SerDes| |
                 |   +-------+   +--------+   +------+ |
                 |       ^           ^            ^    |
                 |       |           |            |    |
                 |   +---+-----------+--+         |    |
                 |   | MISC register    |         |    |
                 |   | file (clk mode,  |         |    |
                 |   | PHY_RDY, status) |         |    |
                 |   +------------------+         |    |
                 +--------------------------------+----+
                                                  |
                         SMC (SiP service)        |
  U-Boot ---------------------------------------> TF-A (EL3)
                         rerate / get status      owns the COMPHY

Software layering
-----------------
  +--------------------------------------------------+
  | dwc_eth_xgmac.c   generic XGMAC driver           |
  |   xgmac_ids[] --> struct xgmac_config            |
  |                       .ops = xgmac_mp201_ops     |
  +------------------------+-------------------------+
                           |
  +------------------------v-------------------------+
  | dwc_eth_xgmac_mp201.c   MP201 glue               |
  |   register file, mode table, fixed-link PHY      |
  +-----------+-----------------------+--------------+
              |                       |
  +-----------v----------+  +---------v--------------+
  | PCS uclass (pcs.h)   |  | mp201-smc.c            |
  |   pcs_set_config()   |  |   mp201_comphy_ops     |
  |   pcs_get_state()    |  |   rerate / get_status  |
  |   pcs_disable()      |  +---------+--------------+
  +-----------+----------+            |
              |                       | arm_smccc_smc()
  +-----------v----------+            v
  | DW XPCS driver       |         TF-A (EL3)
  +----------------------+

Probe and link-up sequence
--------------------------
  xgmac_probe_resources_mp201()
    |
    |-- dev_read_phy_mode()            interface mode from DT
    |-- find the mode                  1000BASE-KX, 10GBASE-R, 10GBASE-KR
    |-- "marvell,eth-ss-rf"            register file, then port number
    |-- "marvell,comphy-lane"          SerDes lane
    |
    |-- "marvell,comphy-rerate"? ----> SMC: speed change request
    |
    |-- mp201_rf_prepare()
    |     clock mode (only in reset), release PHY_RDY / energy detect
    |
    |-- "pcs-handle" -> probe XPCS     after the reset, so the PCS driver
    |                                  sees the reset value of its registers
    |-- pcs_set_config(iface, neg_mode)
    |-- mp201_wait_link()              PCS link, plus AN for in-band modes
    |-- mp201_rf_check_link()          register file agrees with the PCS
    |
    '-- fixed_phy_create()             fixed-link with the speed of the mode
          on any failure: pcs_disable()

Device tree
-----------
  ethernet@N {
          compatible = "marvell,mp201-dwxgmac";
          phy-mode = "10gbase-r";           /* mode table in the glue */
          pcs-handle = <&xpcsN>;            /* PCS uclass device */
          marvell,eth-ss-rf = <&eth_ss_rf>; /* shared register file */
          marvell,comphy-lane = <L>;        /* SerDes lane */
          marvell,comphy-rerate;            /* optional: set the rate
                                               through the firmware */
          fixed-link { speed = <10000>; full-duplex; };
  };

The link is always a fixed-link node, also on boards where a PHY sits
behind the SerDes, because the XGMAC has no MDIO bus here. The glue
sets the speed of the fixed link from the interface mode.

Design choices I would like feedback on
---------------------------------------

 1. Link and speed handling when no external PHY is present

    The glue supports configurations both with and without an external
    PHY. When there is no external PHY, the generic dwc_eth_xgmac driver
    has no struct phy_device from which to read link state and speed.
    In that case the glue creates a fixed-link PHY that always reports
    the link as up. The speed of the fixed link is set once, at probe,
    from the configured interface mode (for example 10000 Mbps for
    10GBASE-R). It is not updated afterwards, even if the XPCS later
    reports a different speed.

    Is a fixed-link PHY an acceptable way to convey the "no external
    PHY" case to the generic driver? If the speed can change after
    probe, for example after in-band autonegotiation in the XPCS, should
    the glue update the fixed-link state from the XPCS-reported speed, or
    should the generic driver have a hook for a PCS or glue to supply
    link and speed directly, so that no synthetic PHY is needed?

 2. Link and speed management when both XPCS and an external PHY are
    present

    When the XPCS is used together with an external PHY, there are two
    links to coordinate: the XPCS-to-PHY link on the system side and
    the PHY-to-medium link on the line side. U-Boot has no phylink-style
    framework to coordinate them.

     - Which component should be authoritative for the final speed and
       link state: the external PHY (through phydev->speed,
       phydev->duplex and phydev->link after phy_startup()) or the
       XPCS?
     - If the PHY changes its line-side speed, how should the XPCS and
       MAC be reconfigured? This includes whether the PCS needs rate
       adaptation or a mode change.
     - Where should that reconfiguration happen: in the glue, which
       would hook into the generic driver's link-up path, or in the
       generic driver itself?

 3. SGMII support in the generic dwc_eth_xgmac driver

    MP201 will add SGMII support with in-band (Clause 37)
    autonegotiation. The generic dwc_eth_xgmac driver has no SGMII or
    PCS awareness. It only applies the 10, 100 and 1000 Mbps MII/GMII
    speed selects from phydev->speed and phydev->duplex in
    xgmac_adjust_link(). It also rejects speeds above 1000 Mbps with
    -EINVAL, such as the 10000 Mbps fixed-link speed the glue sets for
    10GBASE-R and 10GBASE-KR.

    Is the intended model that the PCS or glue resolves the negotiated
    speed and duplex and passes them to the MAC through the PHY state?
    If so, what is the preferred way to pass the AN result from the
    XPCS to the generic driver?

Testing
-------
Tested on the Synopsys VDK (virtual development kit) model of the MP201,
not on real hardware.

On the VDK I checked that the driver programs the hardware correctly:
the register writes (the subsystem register file, the XGMAC and the XPCS
through the PCS driver) are issued in the intended order, and reading
the registers back returns the values that were written.

Not tested:
 - Packet I/O (tftp, ping). The VDK model does not provide a real link
   partner or data path as of now but will try this later, so no
   packets were sent or received.
 - Real hardware, including real SerDes (COMPHY) bring-up and a real PCS
   link. The PCS link-up wait and the register file link check were
   exercised only as far as the VDK models them.

Signed-off-by: Akash Nair <akashn@marvell.com>
---
Akash Nair (2):
      net: dwc_eth_xgmac: add the MP201 config
      net: dwc_eth_xgmac: add Marvell MP201 glue

 drivers/net/Kconfig               |  17 ++
 drivers/net/Makefile              |   2 +
 drivers/net/dwc_eth_xgmac.c       |   8 +
 drivers/net/dwc_eth_xgmac.h       |   1 +
 drivers/net/dwc_eth_xgmac_mp201.c | 483 ++++++++++++++++++++++++++++++++++++++
 drivers/net/dwc_eth_xgmac_mp201.h |  39 +++
 drivers/net/mp201-smc.c           | 106 +++++++++
 7 files changed, 656 insertions(+)
---
base-commit: 6ac703795a5500ec93e27a34e39630fd4cfb56a0
change-id: 20261123-rfc-mp201-mac-afa24d59ba4c

Best regards,
--  
Akash Nair <akashn@marvell.com>

