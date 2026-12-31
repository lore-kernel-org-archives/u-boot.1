Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC12606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 01:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=g8S3BqAv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZXSpC/M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 564E640669;
	Fri,  1 Jan 2027 01:46:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uc6Ak7AeYEBe; Fri,  1 Jan 2027 01:46:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9DAD24065B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798767977;
	b=T0iLs6Envv0ra1PoJyBzNzvLvbeMDYcEwkoIFyjY+oIvoiwoWHB896PGfJcEgDQi7au4
	 k8Fl8YTwVA3ERyfDT/C0K8etUS9/omFDCcceSX91rfsH9trx5vv3240iq4R0r+JgPiPCz
	 Nm+k47wAZ8vh1bpPnXzch1rU0y6z4snp6tyLvtM9PKn+4luRlpPGB589tO8jT3VLO3J/d
	 HKHAGiAuZUO0LxKRejVaiPdFaAxWpTWGAsdykbtRmN0vuO1ZNxgdhAA1SDUXfIaSrKNfP
	 m7YXsMjeTTGZGQ5ooZIPgrPfqCBqpWB8EZLayvqp2DdU6PQdndcCzTznhuTW2cQ4aZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798767977;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=MEjpRJ4UMdWM7X0rsI/mX/FpNSZYtGap7Aa9ObHctUs=;
	b=K4TI1RP16YHYEgaV+glam2at1dS4rNcCSuJQtnOGO7ipCo5OagpkRSBPTsgkpoDA2695
	 zzVD1UdyWsm7NKJykGysGHCu+W6NKB/CHDVsOwjg80l9Sc9/tecaQzBRgjl5IjaYOetQC
	 Ts+caxsT5/qIkLPwgcW0I+AK86xYB7xyogCl4OqwAsQHioqkWf9f1O7jMtT/dOR3/0oJZ
	 r1lAgFfLU0o4rUqGEeHFv7/9cQPeEbjktX9kuTPTtWyv4the0+X1Y4I3t8A09keAj36Le
	 0roruyEv2r3tMOpVKNfxxjVWqjEHg37uX9Dph/gwfv6KujIhAPO/bL7jxTva7vqTbUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798767977;
	bh=MEjpRJ4UMdWM7X0rsI/mX/FpNSZYtGap7Aa9ObHctUs=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=g8S3BqAvV2hLGPFTfkwSkgS2GU5lYKihQYurZB8wrBlKhtF7re279Oml94JPevsYF
	 7hS9Igs6nk2S+Ne/og1tvjTFA75/ak1ygKMK+xxp+7llf0XJZVNImT5tMBOJyWpNJP
	 S80Z/UdkArL+h1IRl95Bg2rj5tGHFyPqsweqjxjQT6tiSQ2adAV2tVvxPPRqteFKJ3
	 916hEm4O9hlqtPVp/6IZE4Do5QvTE2mIXTpNLS+0iMsOO8utnC6OF44rGTk85jKTrc
	 VrYQjaDyqVpSFu1wcYQyOidkPKVP/K6C4m0KH9J9lcXcw7YaMKmcvZTSsGiQ4Lzdwv
	 f6c2BDvviHHUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9DAD24065B;
	Fri,  1 Jan 2027 01:46:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2252143
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 047094029F
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eoQHUINv4Yao for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 19:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 076AA4024C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+petr.hodina.protonmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=oZXSpC/M
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 076AA4024C
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 19:23:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 7438142F70;
 Thu, 31 Dec 2026 19:23:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id C0C751F000C4;
 Thu, 31 Dec 2026 19:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798744992;
 bh=MEjpRJ4UMdWM7X0rsI/mX/FpNSZYtGap7Aa9ObHctUs=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=oZXSpC/MJuQzGzYoU2ij25spMRSe7Fc6wbQofYPfbnLkfwW7Ojx7PxeOPDupmiJgY
 pev/YF5Ndac5iYl2/U//AYjFipOsiJ7zypqkwPqt9RRNhVSkzQvojlr66NtaIclNZV
 kPjuoUMmVcHfS7WY4Cn988fXyRk5j8t3yLwut3CWErBAF100PmM9YXhqeJkfqUBRQ1
 Tc6fKKhPgYl+qF/F/4Z8wetiZKjySRGodaBud0IPLpN5p2lR07gzPX4FQGY+pKrRxK
 1xZ9AF7gLdmYXokCCaWd7RQi8gFEjRXlDnmlguMX+NSj5Wv4tlK1ddENnmWoAz57M/
 TFzdU7pSaZDiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 5304554E78;
 Thu, 31 Dec 2026 19:23:11 +0000 (UTC)
From: Petr Hodina via B4 Relay <devnull+petr.hodina.protonmail.com@kernel.org>
Subject: [PATCH v3 00/14] pinephone-pro-rk3399: enable display and USB gadget
Date: Thu, 31 Dec 2026 20:23:05 +0100
Message-Id: <20261231-b4-pinephone-pro-defconfig-v3-0-6695bcd44f80@protonmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NwQrCMBAFf6Xk7EqStkn15H+IhyZu7IpNSlKLI
 v13U70Igngc3mPmwRJGwsS2xYNFnChR8BnKVcFs1/oTAh0zM8mlElxwMBUM5HHogkcYYoAjOhu
 8oxO4pmwVb3WtlWZZMER0dHvJ94c3p6s5ox0X4/LoKI0h3l/1SSy/v0KTAAF1XTUaGyvVBnd5H
 4PvW7qsbejZUpvkp0/89EngoIw2WNbOIOov3zzPT+IaPn4rAQAA
X-Change-ID: 20261010-b4-pinephone-pro-defconfig-f83a60a75767
To: u-boot@lists.u-boot-project.org
Cc: Simon Glass <sjg@chromium.org>, 
 Philipp Tomsich <philipp.tomsich@vrull.eu>, 
 Kever Yang <kever.yang@rock-chips.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Peter Robinson <pbrobinson@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Ondrej Jirman <megi@xff.cz>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Anatolij Gustschin <ag.dev.uboot@gmail.com>, 
 David Heidelberg <david@ixit.cz>, Rudraksha Gupta <guptarud@gmail.com>, 
 Lukasz Majewski <lukma@nabladev.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798744990; l=3266;
 i=petr.hodina@protonmail.com; s=20260107; h=from:subject:message-id;
 bh=VVpOGVFnZTXBFstOJX+p6Uejep/KezNv77RtB0c0pgc=;
 b=5dXyeeUiGTRsihlbKVUcBdOT+eTA9CAMUapOmfe/+YvKldFBj6xy2oxHXfVCJ9SegR1eKxA8h
 V7fbgDISoFnD/7bXF+ok6kzokWSmTCtU1SrVJxeUOixEh2uGnspCjLN
X-Developer-Key: i=petr.hodina@protonmail.com; a=ed25519;
 pk=3QaVc6AaAu1IsyyH86+LIOOFhD7kCws8Xhe+wwyE7Bg=
X-Endpoint-Received: by B4 Relay for petr.hodina@protonmail.com/20260107
 with auth_id=594
X-Original-From: Petr Hodina <petr.hodina@protonmail.com>
X-Mailman-Approved-At: Fri, 01 Jan 2027 01:46:08 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: petr.hodina@protonmail.com
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the MIPI-DSI panel and the USB gadget stack on the Pinephone Pro,
together with the buttons, DFU, mass storage and watchdog needed to drive
it without a serial console. The DSI/VOP display code is based on Ondrej
Jirman's tree and was tested on a Pinephone Pro. The volume keys depend on
the "button: adc: implement get_code()" series.

DFU targets the SPI NOR, so the firmware only needs to be flashed once
with rkdeveloptool and can be updated over USB afterwards. The USB
peripheral devicetree change is being sent to Linux first and is not part
of this series.

Rudraksha Gupta please rebase your changes on the v3 and send for review
the button debounce and enter the the MaskROM image.

Signed-off-by: Petr Hodina <petr.hodina@protonmail.com>
---
Changes in v3:
- Drop the USB peripheral devicetree patch, sent to Linux first
https://lore.kernel.org/all/20261231-b4-pinephonepro-uboot-v1-1-7cee52710e32@protonmail.com/
- Drop the VOP clock assignments devicetree patch
- Group SCLK_DPHY_PLL with the other 24 MHz clocks, and implement the
  parents of the VOP dclks instead of ignoring them
- Split the defconfig update into one patch per feature, explain the
  eDP, clk and pause changes
- Add Quentin's Acked-by to the DFU patch
- Link to v2: https://patch.msgid.link/20261011-b4-pinephone-pro-defconfig-v2-0-6b7be35fbee7@protonmail.com

Changes in v2:
- Add USB peripheral mode
- Add the DSI/VOP display stack
- Split into clk, DSI core, lane rate, dphy, display adapter and DTS
- Update defconfig patch
- Define DFU spinor target
- Link to v1: https://patch.msgid.link/20261010-b4-pinephone-pro-defconfig-v1-1-55487e8c269e@protonmail.com

---
Petr Hodina (14):
      clk: rockchip: rk3399: add the clocks the DSI and VOP paths need
      video: dw_mipi_dsi: sync LP command and clock lane handling with Linux
      video: rockchip: dw_mipi_dsi: account for burst mode in the lane rate
      video: rockchip: dw_mipi_dsi: tolerate -ENOENT for the optional dphy
      video: rockchip: dw_mipi_dsi: add a UCLASS_DISPLAY adapter for rk_vop
      configs: pinephone-pro-rk3399: enable the MIPI DSI display output
      configs: pinephone-pro-rk3399: drop the eDP display driver
      configs: pinephone-pro-rk3399: enable the ADC volume keys
      configs: pinephone-pro-rk3399: enable the watchdog
      configs: pinephone-pro-rk3399: enable the USB gadget and DFU
      configs: pinephone-pro-rk3399: enable USB mass storage
      configs: pinephone-pro-rk3399: enable the clk command
      configs: pinephone-pro-rk3399: enable the pause command
      configs: pinephone-pro-rk3399: add a DFU alt setting for the SPI NOR

 configs/pinephone-pro-rk3399_defconfig        | 17 ++++-
 drivers/clk/rockchip/clk_rk3399.c             | 88 ++++++++++++++++++++++++
 drivers/video/dw_mipi_dsi.c                   | 33 ++++++---
 drivers/video/rockchip/dw_mipi_dsi_rockchip.c | 96 ++++++++++++++++++++++-----
 include/configs/pinephone-pro-rk3399.h        |  3 +-
 5 files changed, 210 insertions(+), 27 deletions(-)
---
base-commit: 673981ba9307e7b48ff1ee7882535c1cc86cf49a
change-id: 20261010-b4-pinephone-pro-defconfig-f83a60a75767

Best regards,
--  
Petr Hodina <petr.hodina@protonmail.com>


