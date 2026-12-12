Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C058606A31D
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oIgOPRlN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W97EMGZS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E976A40CF0;
	Sat, 12 Dec 2026 07:02:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EVS6aIHriswQ; Sat, 12 Dec 2026 07:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E3EDE40D0D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058973;
	b=LHSEh9aJd1uMobm6mIgR3ZEcoUHd9V1bOCNNVQ1Pj3ZZKmKNYYUt0BpLAZCieBKXIZBO
	 NO5awhn5d/NM0qXfsCp/hpa/6p2jGgwz7z7rzVlElQU9q5r29aFpUIKcV7zBL/sci67qo
	 NWL3YiU0FZ/KnYYvLpn5jTL3AEHdDRW1ItSR+1om2R1ihTv1yQyzINEGBgGPnNZlCVEr5
	 /k2cYUSBiby0KNjRxJ8kKyQQlS9tovvb4cWdfRz4LL2anPxtA3fuMYXs2ygRG4MsmoBeu
	 Oy/5yDpjJfMZFs4c5F33q7CIoG3h4BPuk0v+bLbPlUNBF3pBDzPSVE/JBqCeBBLUT9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058973;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=fJ5XgC4N/4wg3AqB3pNAuNjgyLdabrlonjTCKQi76/0=;
	b=Uv9vdxt5wOYsalbTzyWsk3xD2VIJbCcoiQxUj4xSdSixg7LE+DOE8c5pHfu6B9kYziT5
	 vR0XKWHqcDNSrl4ptE1bStUcE84lKxgXiRwbxgWr41gc5Xk6BwM2cYhMI5iN3Grx2lkVs
	 hTrblHmCfhyeSyj38ahRXoGN0wMk/BM8Rt4m7o4sTl+RBa3dxR4SVYrJhLoDGNRui0hDH
	 AQJPDMMlc1DXyYsM7dbMxdy+6p6W1fid1CbdWmBw5oDNZOGCtz4pOr5T10ZkIi/MZVlkU
	 Cy/EesUKrmCs1gN3ZIf/zBEB9GY/iZdNJ+rdyZHv3sE5m8MsaZoqBrbYXrapGOhooQQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058973;
	bh=fJ5XgC4N/4wg3AqB3pNAuNjgyLdabrlonjTCKQi76/0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=oIgOPRlNoq5EOXB/05PyVysjW9Q34cSY975pcjg4tOBwjHA6kgJ+HxjkOT93/F0dx
	 xXhLeKC9Lpj+tPVWWPuYJZ3yw6tjZ73YiqgdE8EXa10ncdr861oVm8BfwzjyEVwZ57
	 0o5OnU0F42ZFp3r9FJGzRCxlt7oloWq+b+4X9TUX3dR6UL4YhHGD4QaPLJQOVncioj
	 UTNMFU9fKaR5/hWGASshMkfbMLYSGF8cl4vN5zM2MyNbUeKwRihRvbe/s8MTP6gh07
	 2ER2YQdDQp5TdVLL4k0cBbaZxhryNX9idxqC3ZOKekspHGw1iuCSeWnZwoe0Vly1lo
	 uu6/XwUeBbU4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E3EDE40D0D;
	Sat, 12 Dec 2026 07:02:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 09C2436A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E10E660B88
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n1MOQa7YX4Bm for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2D5E6606D3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=W97EMGZS
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2D5E6606D3
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3BB8611A1;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 86D2C1F01564;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046512;
 bh=fJ5XgC4N/4wg3AqB3pNAuNjgyLdabrlonjTCKQi76/0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=W97EMGZSIbp9egkE57FlJLyPWQuyr02tMikLOHOuiB43i8oWHV+WxaY4Kg1IlPbKA
 8DcyQWSVsLGDMZjBJNVuDD3GDsg7ASpKjBv1DLYQ0rE1z+LDoprvCrhxkgSUmQhEEE
 P3b9HQO6cny8akkcY6xJOqRu4ubBvwlgP8e8dOW+CA03sGi1lAlx+aVRqM1ykLTuAL
 DoEXhwswBCXCFyiR+iEbljrinPY823E6LtVOZlQRMSwUpkAaLU4OuV0ef1MZAoiMl4
 s0VPdajRUWhZg7xZpdpqmMCOrzuEBLkJlusSWG+qAxhFde3dGccJmtW6213/Z23juG
 amkugPU1G8A0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 10BF552C2F;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:08 -0800
Subject: [PATCH 02/10] clk: rockchip: rk3399: Add SCLK_DPHY_PLL rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-2-5752d3cc0ed1@gmail.com>
References: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
In-Reply-To: <20261211-ppp-v1-0-5752d3cc0ed1@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Anatolij Gustschin <ag.dev.uboot@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 =?utf-8?q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Marek Vasut <marex@nabladev.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, Rudraksha Gupta <guptarud@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=847;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=7hcPv/u9V+fpiOd79D09zRVkJeJ4JS3920gcfYKhdec=;
 b=vLardsuEOy3HadmfxKbkzGF/5stGUWLXZfnhOqreAM5+iJ3vvUPDr3Gc0jik3fL1n+GkqBynI
 iv2pDkLYueNBc805AhhTn0Q0DjFxEZL+duV5I79uRQQskXvSIuOPK2C
X-Developer-Key: i=guptarud@gmail.com; a=ed25519;
 pk=ETrudRugWAtOpr0OhRiheQ1lXM4Kk4KGFnBySlKDi2I=
X-Endpoint-Received: by B4 Relay for guptarud@gmail.com/20240916 with
 auth_id=211
X-Original-From: Rudraksha Gupta <guptarud@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: guptarud@gmail.com
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

dw_mipi_dsi_rockchip reads the rate of its "ref" clock, SCLK_DPHY_PLL,
to configure the D-PHY PLL, but the RK3399 clock driver does not know
it. Return the 24 MHz oscillator rate: in clk-rk3399.c in Linux,
clk_dphy_pll is fed from xin24m through clk_mipidphy_ref.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/clk/rockchip/clk_rk3399.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clk/rockchip/clk_rk3399.c b/drivers/clk/rockchip/clk_rk3399.c
index c5c9a691b2d..4420d94583e 100644
--- a/drivers/clk/rockchip/clk_rk3399.c
+++ b/drivers/clk/rockchip/clk_rk3399.c
@@ -977,6 +977,7 @@ static ulong rk3399_clk_get_rate(struct clk *clk)
 	case SCLK_UART3:
 	case SCLK_USB3OTG0_REF:
 	case SCLK_USB3OTG1_REF:
+	case SCLK_DPHY_PLL:
 		return OSC_HZ;
 	case PCLK_HDMI_CTRL:
 		break;

-- 
2.56.1


