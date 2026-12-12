Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB53C606A329
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=tzklRU7L;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aktC7FTt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5F4DB81F3A;
	Sat, 12 Dec 2026 07:02:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U5GHjm2v_yYM; Sat, 12 Dec 2026 07:02:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 58DFC81F5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058968;
	b=HTjPsZB6C3Gf4xPEjkQNybNT/KYWKVRk/S6jsnmNfGHPGJSthvAqc5DjIYJ4osXqCbHb
	 PMqFKsnewmCipOPrk7t+eKy9U1n0o/AC4md4U9SDSZz4pgPYSMylSMHJbB+MQzpvc47wC
	 B6hVjq9pHmEII0Ef6l0WJtpnHzQbZ9cx06qrse+RSzt2zUlKeiIHeggoKyymv4A8g9IHw
	 B9AtvYPwMK+orIbasVx+Ts44zieDImAQ6aELZndv2igmV/pCAc6TJBIy6hwt0aMDqI7y4
	 CdQFOIZKolrNSbCUYFkVsLo/dMwFpW5zjKc/Jx0QQ4Mg4/1o1zuiMNzjtTLOh/Jk8Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058968;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=gvw/3d8Yzl8mWCYXVR5tZt6ZBz2+1Ti6foXOinI63w4=;
	b=J4uOjEEeTbm9QgSGvfplihp+ARJKPe+p0K2R5ND5YBGAlEecpdu24ZBq7DYthMmbfKPe
	 joIWSSVUtgDri1O9XdHJZ2Yyo6/g7y70SNn4ssmFvbzPwvmJcqFyCNNhI6iEHxoJHY4fW
	 qumr9LUwqYYG3SAR6QT6BF44+5ZgWhjkM7XQhSXc0ZnZaP6bjge6hbPaaU5pCY49vOlDV
	 VKGF8zdbCG6wXdqi0d1as9Kt4DE+Q8maoZgOKAe+yGErC+OAvjAjCAM2fu0BBtNEeYN0D
	 EwHIfat5GyXRJfjr5svGZpvKR079vaWKhXepI/UOJzwKvVtqjK+dLDF4c58+kuxdmoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058968;
	bh=gvw/3d8Yzl8mWCYXVR5tZt6ZBz2+1Ti6foXOinI63w4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=tzklRU7Le7XBELYQxtDbASOxe73R3eNJi11ZPta9d5j5STXLH9mgDFaG9r02Pc18D
	 WvFeoesYloE5EePvs8wXJDSLZ6qC43MfswbN/2kMLt0y0JSEFkg/MPqkrF/BpH+Na+
	 BR2vWBa3OiBBkgdfY10vIJNUHH6CET0Y3QuYGfzMsCQYrML0ZoRe+J3IwjH2BZbMe0
	 +gqq22JOoJeXRFGseGgQrl3npXL6v+JkUX5Cqs5NLXEFxsWPzB+ku7CXLgTfBpzuCl
	 fre8K2CJCrQt8urj5AO0hpTU3dLjfzVwTu3edka0/CH69dwyxshLBIJQH2YIWJVXHX
	 M9b2NJVCKCeyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58DFC81F5E;
	Sat, 12 Dec 2026 07:02:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE1A836A
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CFB5B40173
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JRrRV0q_mx7n for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2336E4007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=aktC7FTt
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2336E4007C
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B286761256;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B44E21F01565;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046512;
 bh=gvw/3d8Yzl8mWCYXVR5tZt6ZBz2+1Ti6foXOinI63w4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=aktC7FTtEswIoN4uOqvLMI9mzNVsPGv6hvQCTdsKLRguuf/Lw0wefcTYowt7SFdC5
 orpSDde+573AEyuRfGt1D1ijma4UyvZ861BMUIPD5K699kOEoiBnR2Ichx9fFZLjkc
 r1WCgS0SNqfF+U9hVSGnkdX8fpDcy2sSmFEZo4RbXc1co3k1rU/7Eyq1WMdrGKYJv6
 UkwwzJF/ZU8vYTNFQezFH8Idt6n9SEvonbRMOYGVK9OxW4ZorL6KF5GIvjw6KyqgtP
 87s+Ne4tzRHWeZ3cf1s0j/yJoi6pTfzqx9pd4qLx6PyH7z4X9ixbLJbwFOkHsTkeus
 3WI7yd76R+IhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 3E37952C33;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:09 -0800
Subject: [PATCH 03/10] video: rockchip: Select MIPI_DPHY_HELPERS from
 DISPLAY_ROCKCHIP_DW_MIPI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-3-5752d3cc0ed1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=800;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=BfKPDk5iIbwwVlB4qmTN1kr2xqARTPcf4vmDXyO7ya8=;
 b=VfR4fHLJZcZq0ZzI2TDJbNPeNN9/hyUGPgvRtZvVcxK4yfof6B8sgD91kbw1kL4UXtfb+I7L4
 8op0uWWRp3dAAOM3HdAAfEPhLpG9skzkaKeispwdXx2ZM+7ugh/Jt/q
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Rudraksha Gupta <guptarud@gmail.com>

dw_mipi_dsi_rockchip calls phy_mipi_dphy_get_default_config(), which
only exists with MIPI_DPHY_HELPERS. Unless another driver happens to
select that option, the build fails to link. Select it.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/video/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/rockchip/Kconfig b/drivers/video/rockchip/Kconfig
index 41d249cb90c..ff2ec4e2721 100644
--- a/drivers/video/rockchip/Kconfig
+++ b/drivers/video/rockchip/Kconfig
@@ -74,6 +74,7 @@ config DISPLAY_ROCKCHIP_DW_MIPI
 	bool "Rockchip Designware MIPI"
 	depends on VIDEO_ROCKCHIP
 	select VIDEO_DW_MIPI_DSI
+	select MIPI_DPHY_HELPERS
 	help
 	  Select the Designware MIPI DSI controller in use on some Rockchip
 	  SOCs.

-- 
2.56.1


