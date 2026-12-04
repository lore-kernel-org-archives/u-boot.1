Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF519606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 00:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OqtapU1s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T19UCWEH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2168C40DAD;
	Fri,  4 Dec 2026 00:58:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kgBr2a3kIFLP; Fri,  4 Dec 2026 00:58:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E715840DA6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796345933;
	b=YCUAZc3taEAu3KLROAObwByxwT9wZl5U6caQGh4hS+mkmAds5XlSfEdnHHMsCgeXtNAz
	 LeFa4Jc8GMMBplTVHsWyMzct+ZAmW8IaHvOSM4EJoEgQBlqZQkoFTELMPj3uLYX77OuNQ
	 GeebEuOuWeDE4BhbDagJkfEJv8UpfP7yQg5yMk5qsNbSTYdyoWBRVI1RrY0e4tYOhxuZD
	 sdmozT8llhFfOnlYdhwyW435c2JfAVtNNwtGWVjpbRgFZPU+bN+ozfYnZfhNkCAfUAMRY
	 ZpDx4qxIt0+1ezdTDL5A+x+dqwimiI4IiMUy+3liw3ze38uiOxi5evFlmpgHwe6shoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796345933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=GjAzPECT/r/FEH/PXD9hbHVcE6JHm9j5aEELvscm/+w=;
	b=J97cfy6UjavU8zJEZAizj7cBLF7LvpQcv7FIx60c3NjubnzI9xEicu637o38cMzkkvOL
	 r9TFvVtqNC2H2NkwRwxwkglykop2V0HlYOwJ7ow2D0dcexVu5P9TicS0ByqYLvFO1bnC0
	 TEzYEPONG+lZ2H0J25PiO3OJ9aGzh/P9b2bAXClLWTzivx5MIsTk/nd9pzjhLPsDdUdA5
	 6GEQcMuLMSk7SV9otQfW3d9/PFF/Ra4LvQ6kY14Uol+XTVvkDt20a1n0RZo4bSdgZgSGP
	 lHJ0W/Tm5Z5u9LfNIH/1GMBwE5t7GkpBdk8DpkoKdSAfXXGc1b2Um9EL0bVHoozjp6g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T19UCWEH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796345933;
	bh=GjAzPECT/r/FEH/PXD9hbHVcE6JHm9j5aEELvscm/+w=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=OqtapU1snNwN1o5VuDm4PVrhMFXr/ZSHqwjI8W0/UgUHvbmDKKuWPn1GAH2t7Uokl
	 qERUQTvRR5mavcZVkHQopizCQ4wxv5OwrL2L4DkCHWmjJOow/94/mNr9AgrtC8mDb5
	 b4u/cq9jwTIpk266qmkr0U/55OgBQ9FP2rBF3AoPCcJR6I5670g/NjttGLrL/0kI4n
	 voueyyiHcDH/6gLDbKCpCzSPlHaJeUgOzeAMa6cpY1/QVGK1uvNkXkQ7DW7OsT80kM
	 EehlyTVuvwy5yGrDQypuDML6x09TusdbrTUlrASFhOzfRIEvSB5+lyITc6sSmPIUbr
	 fuGRu9PCIF7Aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E715840DA6;
	Fri,  4 Dec 2026 00:58:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B90BF36A
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:58:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9E07440DA6
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:58:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edkOwFbeixQE for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 00:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8925740DA3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1229; helo=mail-dl1-x1229.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=T19UCWEH
Received: from mail-dl1-x1229.google.com (mail-dl1-x1229.google.com
 [IPv6:2607:f8b0:4864:20::1229])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8925740DA3
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:58:50 +0000 (UTC)
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso759082c88.1
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 16:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796345929; x=1796950729;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=GjAzPECT/r/FEH/PXD9hbHVcE6JHm9j5aEELvscm/+w=;
 b=T19UCWEHSowfHADmq4AOcp2wDbSzgDNa+Lf7sUFUMABIlyVtm67+O7fKgcNAShGEOt
 +8e3bncQtaZp9MGd3fY913cTNmsLAaEWHOiuFnq2WAikt6l0eIa7fI9LsRtfLJP3TFvd
 V08+YGfv3xIOLV8RDTnMKH1uIDIwdpRtiTiFVpIWs81otHI7qJaIPgkZcPfst5EORtVO
 ZiWqk71bbkQ+2d2uAPih+Xw9NIrp7myg+OsC1FZUBey7xUjHqdketcYZhd+vdfTmQVd2
 tcowQNrbs/AUlCxtHVQ6qh03y6SfsSEhmO+Jsp2vu9iPvWPdK03gaHX5YG0mGQ/cjX2Z
 hxow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796345929; x=1796950729;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GjAzPECT/r/FEH/PXD9hbHVcE6JHm9j5aEELvscm/+w=;
 b=Dam+CwCIudSZyLTAAelQYM0nUQNLOiZXbIl9SThZGS33IqT/Q0VN03N/g7tF0pBkzh
 heFqEQI0b6FMsnaGoMhcs0eP+z4MSx+2ELK06tQComZI7Vtcp0ww+rH8MlLXIsr5dpiY
 PAy5UEyKH5SX3jLtY2fWSjrV3XWwXBiAHOzuWrSlWwq4WSsC5UKlftDrNm3f1/nvvcWt
 +x3JwxHLm0nUPQ/TJJx6tdWa/KWAgcvMAksfQnrtzF+Hz9RY9ljFTC/moBtLoGa61jhR
 tPYIroXfubw9D4ehhUOpNoCvyHDE0ILncRgnQX7qQ6TFfM3RoHYoGZ980ZFrPwOebhYw
 meYA==
X-Gm-Message-State: APuU4Z8HgSCzMZvwkKH6xSRiaM/SdZmtiEQ4NkHpxFF/aYNJ/uH1hyqf
 JCa18HHrazbhU9RBnzrJ0tZN7uwA7MmsRTjaJolrmxxr3VlVEBDMqH1A
X-Gm-Gg: AZFdTZcMoy3924K3vzIYTd1iQGin0pDIvTKy9pdv1Fe9ISNzYjiBu+BPd9qfORqjWlT
 l+q5SF5UbesyuR1kXcoP3HxygS1Dnz7MiItFALZQ35F/srdU2VwPcsqPCPyIKyV8k+OYv7i/IK5
 ypQG+Bm3ynjKTUFVvWW69dsyOuf7uz1+ybnYV0yw0QGK40B5M2jpLEjusBk6Mcn37l/++QhHFiI
 C6PM2p25mr1IV6zPaUYVNfFyV/S/epBuXarrVKk8yrb21ay2lUkmaDHPSEWa2l4g1RuvD7wgZV9
 jYRj9CnvTVdEUTAO0qh32KX2N5Lv4apYs1oQ5myV/7v1VWsYARY2D4naGpR/JBF5LIe/qcQtuQr
 aEhHixaqtCExQ4SY5xwQQPuk1tDlKWzZWnEEVH1g0rRNqaKyHHQGA06jk7uqkkO7iUoELRfVRwX
 FnZEVPDHleJTdT+bXHH6CvHf4lC0hFZ+/HFKg1pW2rKOiNBbIHMoBPQdn70NAyvmyzUHWdM1z2U
 Dl5fA68alMpHDONUJ5iWof6KAlfiwCVM++mjIzhejTrjO9q6kuxl6hcXm06CzbDSZSrzyv6WbA0
 qENbR/0/smUQl1vweQxEExmaq8Ak7XQ/dTNexKfO24KGAEGy8chT4cLVK2V0jNyQwvD7TbyJts7
 toHWZQuWu1mGvGmfYOFhM8R8=
X-Received: by 2002:a05:7023:e51:10b0:1b5:10cf:c402 with SMTP id
 a92af1059eb24-1b5d70cef24mr501804c88.10.1796345928996; 
 Thu, 03 Dec 2026 16:58:48 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net
 ([2804:1b3:a800:6177:8252:4244:9695:92ee])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d646ce0fsm1891565c88.12.2026.12.03.16.58.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 16:58:48 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: trini@konsulko.com
Cc: u-boot@lists.u-boot-project.org, Joy Zou <joy.zou@nxp.com>,
 Alice Guo <alice.guo@nxp.com>, Andrej Picej <andrej.picej@norik.com>,
 Florijan Plohl <florijan.plohl@norik.com>,
 Primoz Fiser <primoz.fiser@norik.com>, Ye Li <ye.li@nxp.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Markus Niebel <Markus.Niebel@ew.tq-group.com>,
 Max Merchel <Max.Merchel@ew.tq-group.com>,
 Mehmet Fide <mehmet.fide@screeningeagle.com>
Subject: [GIT PULL] Please pull u-boot-imx-next-20261203
Date: Thu,  3 Dec 2026 21:58:41 -0300
Message-ID: <20261204005843.398200-1-festevam@gmail.com>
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

The following changes since commit b087acc3a35723739373fe074066cd17a95c123b:

  armv8: mmu: sync emergency page table attribute updates (2026-12-02 10:53:13 -0600)

are available in the Git repository at:

  https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261203

for you to fetch changes up to 91ae82868a7f88fc3b4dc856205a4bee9c4df9f1:

  board: imx91_qsb: add i.MX91 9x9 QSB support (2026-12-03 17:44:27 -0300)

u-boot-imx-next-20261203
------------------------

CI: https://git.u-boot-project.org/u-boot/custodians/u-boot-imx/-/pipelines/2243

- Fix Colibri VF50 distro boot and PXE downloads by moving their load
  addresses below U-Boot’s reserved memory.
- Add TQMa6 SPL support with dynamic RAM timing and device tree
  selection, support 2 GiB DRAM and i.MX6DP/QP variants, and unify MMC
  and SPI configurations with environment selection based on the boot
  medium.
- Add support for the Engicam i.Core MX8M Plus FE C.TOUCH 2.0 and its 1
  GB LPDDR4 configuration. Load the environment from the boot device and
  scan that device first by default.
- Fix i.MX9 SCMI startup by invalidating stale ELE data that can cause
  i.MX952 image-loading failures and extending the early DDR mapping to
  cover U-Boot.
- Enable CAAM in SPL for HAB secure boot on phyCORE-i.MX8MM, select FIT
  overlays based on hardware detected via the SoM EEPROM, and enable USB
  image loading on phyGATE-Tauri-L.
- Add support for the NXP i.MX91 9x9 Quick Start Board.
----------------------------------------------------------------
Alice Guo (1):
      power: pf9453: define configuration value macros

Andrej Picej (1):
      board: phycore_imx8mm: Add automatic overlay handling for fitImage boot

Dario Binacchi (3):
      board: engicam: imx8mp: boot from the boot device first
      arm64: dts: imx8mp: add Engicam i.Core MX8M Plus FE C.TOUCH 2.0 DTS
      board: engicam: imx8mp: support i.Core MX8M Plus FE C.TOUCH 2.0 board

Florijan Plohl (1):
      configs: imx8mm-phygate-tauri-l: Enable USB Host support

Joy Zou (2):
      arm: dts: imx91-9x9-qsb: add U-Boot specific dtsi
      board: imx91_qsb: add i.MX91 9x9 QSB support

Markus Niebel (1):
      board: tqma6: add support for variants with i.MX6DP/QP CPU

Max Merchel (5):
      configs: tqma6: rename .defconfig to .config
      configs: tqma6: add memtest config
      board: tqma6: add SPL support
      board: tqma6: unify mmc and spi configs
      board: tqma6: add support for TQMa6 with 2GiB DRAM

Mehmet Fide (1):
      colibri_vf: move scriptaddr and pxefile_addr_r out of the U-Boot region

Michael Trimarchi (1):
      board: engicam: imx8mp: add 1GB LPDDR4 memory configuration

Primoz Fiser (1):
      board: phytec: phycore-imx8mm: Enable CAAM in SPL

Ye Li (2):
      imx9: scmi: Fix cache issue in calling ele_get_info
      imx9: scmi: Extend early DDR mapping to cover U-Boot

 arch/arm/dts/imx6qdl-mba6-u-boot.dtsi              |    6 +
 arch/arm/dts/imx6qp-mba6b-u-boot.dtsi              |    8 +
 arch/arm/dts/imx8mp-icore-mx8mp-ctouch2.dtsi       |  166 ++
 .../dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi  |  125 ++
 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2.dts     |   17 +
 arch/arm/dts/imx8mp-icore-mx8mp-fe.dtsi            |   62 +
 arch/arm/dts/imx8mp-icore-mx8mp.dtsi               |  199 ++
 arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi             |   29 +
 arch/arm/mach-imx/imx9/Kconfig                     |   10 +
 arch/arm/mach-imx/imx9/scmi/soc.c                  |   33 +-
 arch/arm/mach-imx/mx6/Kconfig                      |    6 +
 board/engicam/imx8mp/Kconfig                       |   19 +
 board/engicam/imx8mp/MAINTAINERS                   |    8 +
 board/engicam/imx8mp/Makefile                      |    3 +-
 board/engicam/imx8mp/icore_mx8mp.c                 |   25 +
 board/engicam/imx8mp/lpddr4_1gb_timing.c           | 1850 ++++++++++++++++++
 board/nxp/imx91_qsb/Kconfig                        |   12 +
 board/nxp/imx91_qsb/MAINTAINERS                    |    7 +
 board/nxp/imx91_qsb/Makefile                       |   16 +
 board/nxp/imx91_qsb/imx91_qsb.c                    |   50 +
 board/nxp/imx91_qsb/imx91_qsb.env                  |   98 +
 board/nxp/imx91_qsb/lpddr4_timing.c                | 1998 ++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_1600mts.c        | 1998 ++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_1600mts_ecc.c    | 1998 ++++++++++++++++++++
 board/nxp/imx91_qsb/lpddr4_timing_ecc.c            | 1998 ++++++++++++++++++++
 board/nxp/imx91_qsb/spl.c                          |  140 ++
 board/phytec/phycore_imx8mm/phycore-imx8mm.c       |   26 +
 board/phytec/phycore_imx8mm/spl.c                  |    5 +
 board/tq/tqma6/Kconfig                             |   38 +-
 board/tq/tqma6/Makefile                            |    9 +
 board/tq/tqma6/clocks.cfg                          |   26 -
 board/tq/tqma6/spl_mba6.c                          |  187 ++
 board/tq/tqma6/spl_tqma6.c                         |  179 ++
 board/tq/tqma6/spl_tqma6dl_ram.c                   |  194 ++
 board/tq/tqma6/spl_tqma6q_ram.c                    |  193 ++
 board/tq/tqma6/spl_tqma6qp_ram.c                   |  148 ++
 board/tq/tqma6/spl_tqma6s_ram.c                    |  145 ++
 board/tq/tqma6/tqma6.c                             |  123 +-
 board/tq/tqma6/tqma6.h                             |    4 +
 board/tq/tqma6/tqma6_mba6.c                        |  139 +-
 board/tq/tqma6/tqma6dl.cfg                         |  125 --
 board/tq/tqma6/tqma6q.cfg                          |  126 --
 board/tq/tqma6/tqma6s.cfg                          |  126 --
 configs/imx8mm-phygate-tauri-l_defconfig           |    4 +
 configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig    |  106 ++
 configs/imx91_9x9_qsb_defconfig                    |  154 ++
 configs/imx91_9x9_qsb_inline_ecc_defconfig         |    3 +
 configs/phycore-imx8mm_defconfig                   |    1 +
 ...6_common.defconfig => tqma6_mba6_common.config} |   44 +-
 configs/tqma6_mba6_mmc.defconfig                   |    3 -
 configs/tqma6_mba6_spi.defconfig                   |    6 -
 configs/tqma6dl_mba6_defconfig                     |    6 +
 configs/tqma6dl_mba6_mmc_defconfig                 |    5 -
 configs/tqma6dl_mba6_spi_defconfig                 |    5 -
 configs/tqma6q_mba6_defconfig                      |    6 +
 configs/tqma6q_mba6_mmc_defconfig                  |    5 -
 configs/tqma6q_mba6_spi_defconfig                  |    5 -
 configs/tqma6qp_mba6_defconfig                     |    5 +
 configs/tqma6qp_mba6_uuu_defconfig                 |    2 +
 configs/tqma6s_mba6_defconfig                      |    6 +
 configs/tqma6s_mba6_mmc_defconfig                  |    5 -
 configs/tqma6s_mba6_spi_defconfig                  |    5 -
 doc/board/nxp/imx91_9x9_qsb.rst                    |   69 +
 doc/board/nxp/index.rst                            |    1 +
 include/configs/colibri_vf.h                       |    4 +-
 include/configs/imx8mp_icore_mx8mp.h               |    7 +-
 include/configs/imx91_qsb.h                        |   19 +
 include/power/pf9453.h                             |    8 +
 68 files changed, 12554 insertions(+), 604 deletions(-)
 create mode 100644 arch/arm/dts/imx6qp-mba6b-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-ctouch2.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2-u-boot.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe-ctouch2.dts
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp-fe.dtsi
 create mode 100644 arch/arm/dts/imx8mp-icore-mx8mp.dtsi
 create mode 100644 arch/arm/dts/imx91-9x9-qsb-u-boot.dtsi
 create mode 100644 board/engicam/imx8mp/lpddr4_1gb_timing.c
 create mode 100644 board/nxp/imx91_qsb/Kconfig
 create mode 100644 board/nxp/imx91_qsb/MAINTAINERS
 create mode 100644 board/nxp/imx91_qsb/Makefile
 create mode 100644 board/nxp/imx91_qsb/imx91_qsb.c
 create mode 100644 board/nxp/imx91_qsb/imx91_qsb.env
 create mode 100644 board/nxp/imx91_qsb/lpddr4_timing.c
 create mode 100644 board/nxp/imx91_qsb/lpddr4_timing_1600mts.c
 create mode 100644 board/nxp/imx91_qsb/lpddr4_timing_1600mts_ecc.c
 create mode 100644 board/nxp/imx91_qsb/lpddr4_timing_ecc.c
 create mode 100644 board/nxp/imx91_qsb/spl.c
 delete mode 100644 board/tq/tqma6/clocks.cfg
 create mode 100644 board/tq/tqma6/spl_mba6.c
 create mode 100644 board/tq/tqma6/spl_tqma6.c
 create mode 100644 board/tq/tqma6/spl_tqma6dl_ram.c
 create mode 100644 board/tq/tqma6/spl_tqma6q_ram.c
 create mode 100644 board/tq/tqma6/spl_tqma6qp_ram.c
 create mode 100644 board/tq/tqma6/spl_tqma6s_ram.c
 delete mode 100644 board/tq/tqma6/tqma6dl.cfg
 delete mode 100644 board/tq/tqma6/tqma6q.cfg
 delete mode 100644 board/tq/tqma6/tqma6s.cfg
 create mode 100644 configs/imx8mp-icore-mx8mp-fe-ctouch2_defconfig
 create mode 100644 configs/imx91_9x9_qsb_defconfig
 create mode 100644 configs/imx91_9x9_qsb_inline_ecc_defconfig
 rename configs/{tqma6_mba6_common.defconfig => tqma6_mba6_common.config} (64%)
 delete mode 100644 configs/tqma6_mba6_mmc.defconfig
 delete mode 100644 configs/tqma6_mba6_spi.defconfig
 create mode 100644 configs/tqma6dl_mba6_defconfig
 delete mode 100644 configs/tqma6dl_mba6_mmc_defconfig
 delete mode 100644 configs/tqma6dl_mba6_spi_defconfig
 create mode 100644 configs/tqma6q_mba6_defconfig
 delete mode 100644 configs/tqma6q_mba6_mmc_defconfig
 delete mode 100644 configs/tqma6q_mba6_spi_defconfig
 create mode 100644 configs/tqma6qp_mba6_defconfig
 create mode 100644 configs/tqma6qp_mba6_uuu_defconfig
 create mode 100644 configs/tqma6s_mba6_defconfig
 delete mode 100644 configs/tqma6s_mba6_mmc_defconfig
 delete mode 100644 configs/tqma6s_mba6_spi_defconfig
 create mode 100644 doc/board/nxp/imx91_9x9_qsb.rst
 create mode 100644 include/configs/imx91_qsb.h
