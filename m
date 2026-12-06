Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A97606A324
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ggtu8t/K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmhaJgFW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC72C606A0;
	Mon,  7 Dec 2026 13:15:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xauk7ssogF7G; Mon,  7 Dec 2026 13:15:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F2F08606F2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649304;
	b=SYUrWEijUZm69A4io9TMdO2xfb6a77V1R83XHNAAIbID42fD6qKsSbqjkUChGvWEFsW8
	 tfNIAhQ0rtfUXS4Qt1zUOKuONYpLIWbtSULyJq+il7yKOKJicvzZX+2nuEmrCihXT1ZNx
	 xu1e/hIrBYgEdh7w1JLBTFV/yjaVMRGs1d+M+Fb72dX+ps92dRxGwl4To8W7v7CpzwdlO
	 KxfgUFdLdQc3TdZnwzfOEMzwlsYlrXPp9V7WOSxC5K7YKGfPW9T633u/PZyYksL2P7rb3
	 kyP/GwPUrWYdFyQ/ySTQHDuYm1nUp1x82+3f491Xz8pamY1WNhsy7nfYSe8xUZcHfqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=eaT/2znbG4WY0bDKjdiDkCd7natCYtYghfo3fMvHCjY=;
	b=hhpGDssLmLYmer7P4ucvSo7W1GcvxZ+R9VckD6znAG5HYeFShzIF5UTLD53dHOFoUv/k
	 zgtm8v3E9ByOh+eL7vd32v2CnawVADM8i+moBdBjb7mZOQlzU8pSKZMUaLRadgfBHZQtp
	 WsOhNDXFsuWhRY0DjiGVSfTuM81Jzzvu6VUMrMKyUX0EeMbN1f1NOHJ8+gzcvtP948myT
	 vXZEOoDCgSqQtZGd8CynJV2JS/NoCXRUvMYMeErbQq39NH/LDBu1QZJKBQX9L0qBfcIxE
	 1F8Ec7LHhOB71fpBMh5+4SC5ivlKkpwkJ4olL/Tyyv36eNxNKE/44K33/kZTehJbDwA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmhaJgFW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649304;
	bh=eaT/2znbG4WY0bDKjdiDkCd7natCYtYghfo3fMvHCjY=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=Ggtu8t/KPhSkKFIHWrFLSQp1Rkpwv1qrkOfAtPtLTlNeHadyqh0aGe3IyMzG4er43
	 iAHyulOpcRjow2BcjuXbKRcoN2zjjUGWVVfL3GFuTF08PBDWsK1kkr25twxhpK1J5S
	 HNTihHEGbOUulEWwZJ4SabReCVa91PyJpjXcXGB50BllamKtrhQkMEGM2vI2O9/xMA
	 AF7e0/yAmKFDZ4QXA9SXHB3SqKUldbOzG+w2c8OipcwAGmkGL08tA1MYQnwlZZFzaK
	 uk1j0k1/4D69zYRdEB2hLXCMZ0SdqdRViw2YKTK0gpuMxzD8F0mTMchXOduhuqSV9w
	 q5uR0A4+Awoog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2F08606F2;
	Mon,  7 Dec 2026 13:15:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4B7E325
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E22436067E
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oznJUZZt4kHQ for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 19:29:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B8FE60673
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=jmhaJgFW
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2B8FE60673
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 19:29:00 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E685A439BB;
 Sun,  6 Dec 2026 19:28:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 5A1441F0092B;
 Sun,  6 Dec 2026 19:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796585339;
 bh=eaT/2znbG4WY0bDKjdiDkCd7natCYtYghfo3fMvHCjY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=jmhaJgFWQ6bLU+jzRP7eHgAHqfWytKL2X2c3Gq0aemO+agDaDTwU9aSS6owkZ8CD5
 QW9dIx9xsvaZwlIU7WChkfR0tf/m39ZaucToReqpnTt/NvameQC4bkemrgtfobrMOG
 54DmsxT88o13eaI69D9wOH6FjyZsva1OrzD+9/G4AhbCXb4YQkrIGabW412bMGbHAX
 BBD+N6oMSC9tlPKGeFhS0Wdzy57+VjNFVKcojTAWd8uXy3pIGV0UrVqSGosV4PXdLl
 bsQ4pGUkebTqD/HySN3TlupOx15XPIa9888h1oYfgsEcSdScS4EWMDEhVdsGx+ZiRm
 H0QGcNiha6fOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B1AA75088B;
 Sun,  6 Dec 2026 19:28:58 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Subject: [PATCH 0/6] Add Qualcomm SM8750 (Snapdragon 8 Elite) SoC support
Date: Sun, 06 Dec 2026 20:18:06 +0100
Message-Id: <20261206-qcom-sm8750-support-v1-0-097c8842f1c5@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO60FWsC/yXMQQqDMBBA0avIrDuQxGrEqxQXGqd1BE3MqBTEu
 zfV5Vv8f4BQZBKoswMi7Szs5wT9yMAN7fwh5D4ZjDKlNqrExfkJZapsoVC2EHxcMbeFdrk1z76
 rIJUh0pu/1/XV3JatG8mt/xWc5w+83HMtdwAAAA==
X-Change-ID: 20261206-qcom-sm8750-support-3751c3724db8
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585337; l=2637;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=FMRmgtoo8uUF2WYes+YgfXESmgNcH0NISbx1hikTiV4=;
 b=Cc45kIOZhEut1e8p6FtJ3V67cA1bTk8cNIT+K5+JG3Kwr3+QCv9tRsrYGWCZvpvfNQfQLZvyf
 bSYeSJgyOVoDW9c4+yiMI2unBTNUpfbaIU/vWLxaeftunuQzUaY12VP
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Upstream U-Boot already carries the SM8750 devicetrees (sm8750.dtsi,
sm8750-mtp.dts, sm8750-qrd.dts) and the RPMh power-domain stub, but
lacks the SoC drivers needed to bring up clocks, GPIOs, USB, and UFS
under the generic qcom_defconfig target.

This series adds SM8750 support ported from mainline Linux drivers:

1. GCC, TCSRCC, and RPMh clock support (USB, UFS, QUPv3, SDCC2, PCIe)
2. TLMM pinctrl driver (215 GPIOs + 4 special pins)
3. M31 eUSB2 High-Speed PHY driver for DWC3 USB
4. QMP UFS PHY V7 register header and SM8750 init tables
5. RPMh interconnect driver (14 NoCs, 120 nodes)
6. qcom_defconfig enablement

Hardware-tested on Qualcomm SM8750 (OnePlus Pad 3) with USB Fastboot /
CDC-ACM, UFS storage reads, and UEFI boot handoff.

Tooling note: patch formatting, upstream U-Boot verification, and
changelog drafting were assisted by Antigravity (Gemini 4 Neon).

---
Lorenzo Golluscio (6):
      clk: qcom: add SM8750 GCC, TCSR, and RPMh clock support
      pinctrl: qcom: add SM8750 TLMM driver
      phy: qcom: add SM8750 M31 eUSB2 HS-PHY driver
      phy: qcom: qmp-ufs: add SM8750 QMP UFS PHY support
      interconnect: qcom: add SM8750 RPMh interconnect driver
      configs: qcom_defconfig: enable SM8750 SoC drivers

 configs/qcom_defconfig                             |    3 +
 drivers/clk/qcom/Kconfig                           |    9 +
 drivers/clk/qcom/Makefile                          |    1 +
 drivers/clk/qcom/clock-rpmh.c                      |    1 +
 drivers/clk/qcom/clock-sm8750.c                    |  361 +++++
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
 18 files changed, 2602 insertions(+)
---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261206-qcom-sm8750-support-3751c3724db8

Best regards,
--  
Lorenzo Golluscio <gollusciolorenzo@gmail.com>


