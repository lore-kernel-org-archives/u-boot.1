Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED39606A323
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=hyL3jbZX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuxDb254
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AC0D5822FF;
	Thu, 17 Dec 2026 13:33:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FvMt4lU-LN2P; Thu, 17 Dec 2026 13:33:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9DDA582302
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514432;
	b=cvD5owpecb8QVsv3ECi8dbcimcuadpB60cMA/TuqFUfIW6V09t2Nz9eJHp8sREBO1bfo
	 l6Ye9vaEaW/dkX4UWOPjA6nIAhem3Am4HHAsQbMkcytMQReAZWGcRpt/qL/eHMYZrwWWX
	 xf0Mcfe8vk+1mJXR0/LO3o2IMKGRS9O7aAgegyRzXs3Cl4e3TEv4hJYnm8J+9vWq7/ZAR
	 PJ1yN66rqD13PHQdPodlEkF1I84hk4o96SyIxWsFHlyp58V16pOzsMZHVuhs8vBZYOnsm
	 /B8lmZbRcATmiCHmFInsJB/OF9wa11wEezfMfLFxFvRmHttzMsVGJrpGvtYJdLxuDdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514432;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=K2OkO43Mg6GaJ+Gm+w1tZpVHdb/FRTQ3iMMf54hhNf8=;
	b=N8Ukquem2Mnt7aPtPiNgumuQhKdw25VJlZoo9xoYH5t8JVqlB4qmcf36VZX7SM/F1SLl
	 HlORWHdBl9Vdg3dlU2GpMRXvD0h5g0SlxNMr0e+S3Sv1DbW+uRg5ORi+V4Avb/I3uRHgv
	 5hSMPfyXHMOj7+QlLdarIByn63OTl70txvFA6HC+ZxdzSRaXmf2Q2+dbUxrMHiTqixXBz
	 yO2lGt1uR0s37VjmayHU8rIppPlyY3vqXeMY1zQ/cwOwOJ8qg9Aazs0xfKhelZoA02WMQ
	 7mk3IAZNBN7knQbJw/Jxe9Ev0Crh/ldjLxS/2m/F7KCVRdjgY7V3ivJ/sQR8wl1RM9w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514432;
	bh=K2OkO43Mg6GaJ+Gm+w1tZpVHdb/FRTQ3iMMf54hhNf8=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=hyL3jbZXVa1z8kyC3NN/AWUf7A4OTAqfF74XO26cTjOElgRh1uhH1Ijlc5ASaUf9y
	 aULF3j1n5nz6eWl8Kf+ULlIPpAyKj9zcJVETqZJlz6iKSfbalRqUonAw4p7AeBDxw4
	 qh9PXJokn+sqWfUzAdOPuH7Oa/XoQwuIJWSVFcOHrmuQGbcjS3I2MmWJp0Ibzoq/Ha
	 fuce8cLPNXEC3FCC+Z5M9MxIyGz/nwF9plrb4xulqy8EkVOuwMtlvF5X2DUmFrkxAu
	 fKB58ueq+v77PYW6trWqGZU5eBFgCIifUUmCWf+gXU0r81+kgN46hfVJQjNaMBqEYs
	 UJk67xHjsjrcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DDA582302;
	Thu, 17 Dec 2026 13:33:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DBC91BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 83C8160B56
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9H2FzeD9s7GV for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 13:02:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 838D560AEE
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=SuxDb254
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 838D560AEE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 13:02:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E3BC0439E4;
 Thu, 17 Dec 2026 13:02:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 277971F00936;
 Thu, 17 Dec 2026 13:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797512564;
 bh=K2OkO43Mg6GaJ+Gm+w1tZpVHdb/FRTQ3iMMf54hhNf8=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=SuxDb254Cwd3OueJXLXy1AgHy18OOiSu2egkXZGeHit0p+9iNBaI7Hy18lv5clxg+
 /kdayt8g8nbvvPIXLpUibrejJ+pr1kz4Hd9MYP87xbuI1UHecTDQTymjtFeVxyFFW7
 BghK1JDgg0x34KRnx3833NnnZ3BZhvZiBU6vfy5z8Sf+inlNCasga0G4Z6bxvkVTEE
 aQ1InF11UGW8bB4sU+VCBW04nai8mB/sEd5NBOXv0JP2+YUJ3zYxMnmoFWdWN5cZzX
 6NKNl9LTqenooj4Ez6D8Jd2gk18psLHy8onw+TW9ZGjq5fn7cDgUYyhrjBrvvqsLxc
 7gm9zQ7xGMOFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 7CA4B54C78;
 Thu, 17 Dec 2026 13:02:43 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH v2 0/8] Add Qualcomm SM8750 (Snapdragon 8 Elite) SoC
 support
Date: Thu, 17 Dec 2026 14:02:35 +0100
Message-Id: <20261217-qcom-sm8750-support-v2-0-c3270d36bfa4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGvdI2sC/32Nyw6CMBBFf4XM2pq2PFpd+R+GBZQCY4TWDhAN4
 d8tuHd5knPPXYFsQEtwTVYIdkFCN0aQpwRMX42dZdhEBsllISQv2Mu4gdGgVc4Zzd67MLFU5cK
 kSmZNrSEufbAtvo/qvfwxzfXDmmlP7UaPNLnwOW4XsXv/HxbBOOMXZbTOZCtMfuuGCp/nqEK5b
 dsXPMSNucgAAAA=
X-Change-ID: 20261206-qcom-sm8750-support-3751c3724db8
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Linus Walleij <linusw@kernel.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512562; l=4106;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=DM/Q51jjgsuQLU1NYN7dCnekg0hbv0wwlUFHNANSnYY=;
 b=8vZBViBVbDq6TggiGVj+00dGVbPO1xWayl1vV1i3paHmvjXbB1emrpz1byWV8Jb/XN4JhHab0
 yMkJb3Q5MObCnlSRNzUCXqfMDtvgoKExOgxNCRI9j8N1wb4KJ8bFQLB
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream U-Boot carries the SM8750 devicetrees (sm8750.dtsi,
sm8750-mtp.dts, sm8750-qrd.dts) and the RPMh power-domain stub, but
lacks the SoC drivers needed to bring up clocks, GPIOs, USB, and UFS
under qcom_defconfig.

This series adds SM8750 support ported from mainline Linux:

1. Allow gate clocks at register offset 0 in qcom_gate_clk_en()
2. Skip the halt check for hardware-gated clock branches
3. GCC, TCSRCC, and RPMh clock support (USB, UFS, QUPv3, SDCC2, PCIe)
4. TLMM pinctrl driver (215 GPIOs + 4 special pins)
5. M31 eUSB2 High-Speed PHY driver for DWC3 USB
6. QMP UFS PHY V7 register header and SM8750 init tables
7. RPMh interconnect driver (14 NoCs, 120 nodes)
8. qcom_defconfig enablement

Tested on a OnePlus Pad 3 (SM8750) using a RAM-booted U-Boot image
with a board-specific DT and test configuration. USB fastboot and
CDC-ACM worked, UFS enumerated six logical units, and a read of LBA 1
on LUN 0 returned the GPT signature. The built-in EFI hello
application ran successfully. Also build-tested with arm64
qcom_defconfig.

AI assistance was used during the initial audit and patch prep; all
changes and tests were reviewed and verified manually.

Changes in v2:
- Patch 1 (new): Allow gate clocks at register offset 0, needed for
  TCSR_PCIE_0_CLKREF_EN at offset 0x0000.
- Patch 2 (new): Skip the halt check for hardware-gated branches.
  Polling GCC_UFS_PHY_AHB_CLK caused UFS probe to fail with -EBUSY
  on the OnePlus Pad 3. After the fix, the idle branch read 0x88000003
  with both CLK_OFF and HWCG set.
- Patch 3: Update the clock-sm8750.c SPDX identifier to
  (GPL-2.0-only OR BSD-2-Clause) to match Linux and use
  GATE_CLK_POLLED() for polled GCC branches (Sumit Garg). Propagate
  clock enable errors.
- Patch 4: Update the pinctrl-sm8750.c SPDX identifier to GPL-2.0-only
  to match Linux (Sumit Garg).
- Collect Reviewed-by tags from Sumit Garg (patches 4, 5, 8) and Neil
  Armstrong (patches 6, 7).
- Rebase onto u-boot/next.
- Link to v1: https://patch.msgid.link/20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com

---
Lorenzo Golluscio (8):
      clk: qcom: allow gate clocks at register offset 0
      clk: qcom: skip halt check for hardware-gated branches
      clk: qcom: add SM8750 GCC, TCSR, and RPMh clock support
      pinctrl: qcom: add SM8750 TLMM driver
      phy: qcom: add SM8750 M31 eUSB2 HS-PHY driver
      phy: qcom: qmp-ufs: add SM8750 QMP UFS PHY support
      interconnect: qcom: add SM8750 RPMh interconnect driver
      configs: qcom_defconfig: enable SM8750 SoC drivers

 configs/qcom_defconfig                             |    3 +
 drivers/clk/qcom/Kconfig                           |    9 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clock-qcom.c                      |    5 +-
 drivers/clk/qcom/clock-qcom.h                      |   14 +-
 drivers/clk/qcom/clock-rpmh.c                      |    1 +
 drivers/clk/qcom/clock-sm8750.c                    |  366 +++++
 drivers/interconnect/qcom/Kconfig                  |    7 +
 drivers/interconnect/qcom/Makefile                 |    1 +
 drivers/interconnect/qcom/sm8750.c                 | 1517 ++++++++++++++++++++
 drivers/interconnect/qcom/sm8750.h                 |  132 ++
 drivers/phy/qcom/Kconfig                           |    7 +
 drivers/phy/qcom/Makefile                          |    1 +
 drivers/phy/qcom/phy-qcom-m31-eusb2.c              |  229 +++
 drivers/phy/qcom/phy-qcom-qmp-qserdes-com-v6.h     |    7 +
 .../phy/qcom/phy-qcom-qmp-qserdes-txrx-ufs-v7.h    |   67 +
 drivers/phy/qcom/phy-qcom-qmp-ufs.c                |  149 ++
 drivers/pinctrl/qcom/Kconfig                       |    8 +
 drivers/pinctrl/qcom/Makefile                      |    1 +
 drivers/pinctrl/qcom/pinctrl-sm8750.c              |  101 ++
 20 files changed, 2621 insertions(+), 5 deletions(-)
---
base-commit: b931b651a1f0af844c8045fb6eb35c8e34c04630
change-id: 20261206-qcom-sm8750-support-3751c3724db8

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


