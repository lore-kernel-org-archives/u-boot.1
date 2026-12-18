Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EE6606A334
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TD8lHmj2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ONWUtU/s
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4A6A60A6F;
	Fri, 18 Dec 2026 18:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kea0QZ-VZR8r; Fri, 18 Dec 2026 18:18:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBDC96069E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617933;
	b=fN4SWD3q8ACcS4RqO2nYlTAucpi8Lo2tMnfHy5WJ9e4EpJW002MNCgTmvQ96G6mtt+UH
	 64se7dfGJbzfZpYvtbeBxRqG7OMTRUkVU4ZPiSr1cv12oyAmGfgISfs908vxig3K+M1Q0
	 7uA7Ih7XBf+4MzxUt/T7Q0IWkUunRV5FYYSFM/8nKyS/tdzwZCV2oLN2UwX77gRC4C/1I
	 BszbzgF/x4Fjv8Ja0XMn4TcgEsJ8+bbu9ALsrIk+NsOgfLO7IWZj49OPvIU/slk+PcCW0
	 AShuNvRGQxTcLVjptCoA+9PTMimYXkTZWV7ahyS5TCJHrUqTNLOIKQkFSBCBOCH4QTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=S/d0l3OppZnd2G60Iag+07aayl6YOQYteLQbNcaTv98=;
	b=ZsNU1/gGO5Hv6OasSd9saQ3w/Yt25e6z9XTEGnFYPUCUN/04Wa63t2kuDFN98OoWbenE
	 i3UAsjY39XIrOxEcDJBNWgZYJcUiqtxuG4xdufZtWIl7CeErVvwnV5Uc6XwPCkGFpgNp+
	 jA7aWc5GOBJlHXjPG+KhfuDrK2P1vhi8U7js7F0LQLOAAXm0jCkct9yoQbu5Pt57PBiMF
	 Iy4L7Gto5NPMg1owrx7sKVaQwonxnHZMYpYhzfcWT6KU6bJJsHxDpDBQC0r4lpGW1Q7A6
	 2HETy7hGyUeFbdn2BRZYCtLrssz/I+ZRXDwG4u62yZFmEwI/pE/XOnXDwGBbit5mHWA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617933;
	bh=S/d0l3OppZnd2G60Iag+07aayl6YOQYteLQbNcaTv98=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TD8lHmj2ip1F8EPcB+xmZuUIQYjvkr2ReTN9iwKXEWI7uqEGaKsxi+TpgxHoYc/fo
	 RDe8NI8udYsvMkC51aCO4LiVWeaUuxaiQenWgJMjNwTUUJfq2OE9dP4BOK8mnvju11
	 HHkX7LnYVbp2ma35n3/RF9U1L1giMeO/HMZgGSTmJwezkEz3/0LQX/zECGYsDkRr9T
	 q0O8lkemA1q6/+nbnghlqR7izyCDlnpW0mFMG2tnIeJPUMYL8Li/3HZoapNX9ojNR/
	 9ae5iHaammdd0OxxiBv1c53HGLLtRmvLaFs1C4nxeoOVrfHXSNRLJXXAGWKBLx1qt6
	 Ht5Vu/z2nHNpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBDC96069E;
	Fri, 18 Dec 2026 18:18:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 19351A58
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:18:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BBB8140124
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:18:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5EEzQgPdSC1w for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 18:18:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C1BE440097
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132f; helo=mail-dy1-x132f.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ONWUtU/s
Received: from mail-dy1-x132f.google.com (mail-dy1-x132f.google.com
 [IPv6:2607:f8b0:4864:20::132f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C1BE440097
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 18:18:49 +0000 (UTC)
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38431138772so2742344eec.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 10:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797617928; x=1798222728;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=S/d0l3OppZnd2G60Iag+07aayl6YOQYteLQbNcaTv98=;
 b=ONWUtU/sHvPXprieVWE6KUI6V3K/6uKWEAXMhfvXcMBpGpkCfcyHbTK1kCVzXdhoIr
 UFK57KgHdo69CGu7bQryYh6EeCWiJva8ZZYrXl3emka/Dc3WOR2p07P5A75n/3hXGhZF
 3SOqjsm1SzaYv5wViARIpWd7nsKBrC1owy60rpDkP/JVfHTCqTCzNeUwRvYeP87TPvAw
 Lq6aY9wh5W3Iw5wahadq43lVjywPUx770KEF3q1+rAVJgy1jNbMmobsQygkxLeDf9H7a
 BbWiTJbZplARQeKyw5GJcnFRI7FnmmpzKjU/NWpLtne52vkPM2t1VRK6xO96tKuB4DWI
 agpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617928; x=1798222728;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S/d0l3OppZnd2G60Iag+07aayl6YOQYteLQbNcaTv98=;
 b=Ac0WHhmjccGJRx0OtlevHTwRMd9iVC9Vl+cTnfTKff3JmcrPIaTGF0N3hFY0xLy338
 wBK4chunpDlb4EwBom4gLGbZeMLj4Gz5lZ67SAl6ETtb505y7+dOphkGm9kwiNRIjBa2
 YLDuXvmTCmrjfxAoDtyMfVeZ1FNLMbINwlZ0cyvKYAm3DaW8BTC/zvF4YbjPa+b5Qw6Z
 rpgTHyxot/cq4e59z4GhqLatvlSrXc4BIJlHc7Av6HmPCufcSFN7HZKOEdP3IcLdZHj4
 IA94tZ/s0kssMyvXuWrkhVofISL3qYnXi6XYScW/J5rCcmqOmdaaCJBNNh9yumtZ9YuO
 /8/Q==
X-Gm-Message-State: AB4q+uGWWEO1TbgkMkvPPi5075VTSHAJBhbDxl6JKtlwwUcFOvHxR0Zg
 jotN0tPGg39n7eGFgep7G6UsFVI3FWxTtB3YnmzMyIUKlUBMk5Q2thEGAVIy6w==
X-Gm-Gg: AZFdTZd0fa2ZDujV4VWVzze8SQduf3V9D/GNeatHi4UAnyX3RQHNM9Uj0EeSTW8Dha5
 KSBDL1TtTZypGzok0IKatg7iWmiiUiUDtSTcDo3kY///kKxR8IhKD8yI+OoyXyqUoTG/26xfFPq
 z5CXC/9dbtL75F1zxrXgfYN2fFT+rF+mBmPyJDqSTF0R4I5+86ZHs79QXxn29vqlBLegpto/c0t
 HoZcSXH1lQt5SocGVK4cfcjC39Fg4iN9AMtrR7Nqm3dC4xqW+mB1lR86bKbj9Sf4Co9tOWcgqtl
 OtOE3RP3xNEddSCCBd0s+QHX3vRlKZhH4q9CM+UnFT/U2trICyX/TRa/PCcwUD3lc1RlJhrCy0X
 uznb59B8j6x0DzpUt9Zef16HX4VTg0ZYxPyQ3+U4eBSSIOW108muPM3F2phrRESPoSUOEdxD5u6
 DQ3HCZ6O1Ht8lkw84r60gLIBB6V59Pq6Y1VhSimkioolkvb/Bx4uxSiyodTeoGNwJiyhXAqryyN
 NOYJnrFgcg+15hK5wtW8VubndO3UeFWOabNV4d+yglvHv04x4lod1MBbBh3CHSi12f/G0XHYCT1
 c2zd8biJJHR2Zzy9Gou6dEbpJ2UPYN56xqipijFIBHYSsml/1u8nHnOtSVzck1Hb1liQOOC5O+4
 92wzqfA4QuBhFmX72j1Plqo8I2CdOQML8hCRNm+rn0Gle
X-Received: by 2002:a05:7301:9e41:b0:386:b5ce:4627 with SMTP id
 5a478bee46e88-38a84df7f12mr3411860eec.30.1797617928304; 
 Fri, 18 Dec 2026 10:18:48 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a801:4013:6475:f87e:217f:a218])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4bf343b5sm30464631eec.15.2026.12.18.10.18.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 10:18:47 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>,
 Alice Guo <alice.guo@nxp.com>,
 Boerge Struempfel <bstruempfel@data-modul.com>,
 Tycho Kirchner <tkirchner@emlix.com>, Clark Wang <xiaoning.wang@nxp.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>
Subject: [GIT PULL] Please pull u-boot-imx-next-20261218
Date: Fri, 18 Dec 2026 15:18:42 -0300
Message-ID: <20261218181843.113561-1-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit 7f0813d8a879f006d19b7ed9fca3c8b4a1d828b2:

  Merge patch series "dts: build the DTS from a directory outside the tree" (2026-12-17 16:37:07 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261218

for you to fetch changes up to ddd1549a4b9c378ae86363588cf1514943deec22:

  board: nxp: imx952_evk: Enable XSPI driver (2026-12-18 13:40:38 -0300)

u-boot-imx-next-20261218
------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/pipelines/2537

- Added NXP LPSPI driver-model support for polled transfers with GPIO
  chip selects, fixed i.MX93 multi-block RX timeouts, and enabled LPSPI7
  and `sspi` on the i.MX95 EVK.
- Made SPL crypto dependencies explicit for hardware SHA, CAAM probing
  and RNG, and chain-of-trust validation. Removing the blanket CAAM
  dependency saves 4,992 bytes on `imx6dl_mamoj`.
- Added a 10 µs delay after uSDHC DMA completion on i.MX91 and i.MX93 to
  prevent stale data during SD and eMMC reads (ERR052357).
- Corrected NXP XSPI clock rates and full-speed STR sampling, and
  invalidated the AHB receive buffer after flash writes and erases to
  prevent stale reads.
- Aligned the XSPI driver with upstream device trees, removed the
  i.MX943 override, and enabled SPI NOR on the i.MX952 EVK with XSPI1
  assigned to bus 0.
----------------------------------------------------------------
Alice Guo (1):
      spi: nxp_xspi: invalidate AHB RX buffer after flash modification

Boerge Struempfel (4):
      imx: imx8m: select SPL_CRYPTO for the SPL CAAM probe
      nxp: select SPL_CRYPTO for CHAIN_OF_TRUST in SPL
      crypto: fsl: select SPL_CRYPTO for the CAAM RNG in SPL
      hash: select SPL_CRYPTO only where SPL hashing needs it

Clark Wang (1):
      spi: fsl_lpspi: Add NXP LPSPI controller support

Francesco Dolcini (1):
      board: toradex: aquila-imx95: remove CFG_SYS_UBOOT_BASE

Tycho Kirchner (2):
      spi: fsl_lpspi: fix multi-block transfers
      spi: fsl_lpspi: make spi_xfer_single() a static function

Ye Li (8):
      board: nxp: imx95_evk: Enable LPISPI driver and sspi command
      mmc: fsl_esdhc_imx: Add workaround for errata ERR052357
      spi: nxp_xspi: Fix xspi_clk_root to 2 * device target rate
      spi: nxp_xspi: improve the sample setting for full speed in STR
      spi: nxp_xspi: Update register and clock name
      arm64: dts: imx943: Remove xspi node u-boot override
      arm64: dts: imx952-evk: Set XSPI1 seq index to 0
      board: nxp: imx952_evk: Enable XSPI driver

 arch/Kconfig.nxp                    |   1 +
 arch/arm/dts/imx943-u-boot.dtsi     |  16 --
 arch/arm/dts/imx952-evk-u-boot.dtsi |   6 +
 arch/arm/mach-imx/imx8m/Kconfig     |   2 +
 arch/arm/mach-imx/imx9/Kconfig      |   2 +
 configs/imx952_evk_defconfig        |   1 +
 configs/imx95_evk.config            |   2 +
 drivers/crypto/fsl/Kconfig          |   3 +-
 drivers/mmc/Kconfig                 |   3 +
 drivers/mmc/fsl_esdhc_imx.c         |   5 +
 drivers/spi/Kconfig                 |   9 +
 drivers/spi/Makefile                |   1 +
 drivers/spi/fsl_lpspi.c             | 511 ++++++++++++++++++++++++++++++++++++
 drivers/spi/fsl_lpspi.h             |  58 ++++
 drivers/spi/nxp_xspi.c              |  45 +++-
 include/configs/aquila-imx95.h      |   3 -
 lib/Kconfig                         |   4 +
 17 files changed, 639 insertions(+), 33 deletions(-)
 create mode 100644 drivers/spi/fsl_lpspi.c
 create mode 100644 drivers/spi/fsl_lpspi.h
