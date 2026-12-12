Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF89606A327
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gXNzU914;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glcqf8su
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5ADBE80FF8;
	Sat, 12 Dec 2026 07:02:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vkkbf7i-e0We; Sat, 12 Dec 2026 07:02:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E30981087
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058975;
	b=BquOxmxAAbM5Rv23v+wBF+tzL72PL+cHaq7/WETRgAjyorJ4j1nl1Jlft+mEUD3lesH+
	 eSXJ7n2Ghb95+kaJyxCLtlvAjMD3VWCh8AhitfGyuMLqnCWU5nHNH8d5E9ttYLcmBaIJP
	 NMLX+YenrDMqHXG0ov3r6IOwGm6VeQYS9yQxUnUYfrTtOAY2kdhKgOeeoZ2w45Amo4Lmk
	 AlrCQJnQGfhxISF16plrXfmrl+yZHDBeTESb/3DiQZN29byji+08Y2IaCLzTUhtWVvafz
	 /YUbpztClkXwNoYFvSfZ/xawGN9n3v4WM3Uf75sX++dPTN4hQI1dmXEeRjsoYJ/UNtQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058975;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=r21zrjC0cu8fkEtzbp+OquPbFLv5aKu0owIpxsfq0u4=;
	b=Tij0U8UTVmX8OYK2uThwMLqK+oDz5RtLiCjxyl+kf/l5vSCHs3R+qdU4kqlksXaySVUc
	 2v1XdWYy+jddWSOaVTja7MwIxfMP2Rb8D64vCrf93+Lxn+f7bi+/RjhKgcqPR3JAevxHk
	 mErIwSdNXDS8Cz7UEyZUlMlsVZNyUmtqzYxR+p26IFqI7eRFAZjIXznBqWRoOYHsbAoek
	 yhRv3Rlv05fOv9FXBYLLKijjbfMZ4BHEjsdMp9ndDkrJILVj2We0Nk9TXjzQ6mFCzNtXW
	 QLmc3aMAnoA+WwD9nS5ZAuRaR/RGyr+eYrHRPFpcla2h4NNrNX4IzFQd+cTQIDRM8dg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glcqf8su;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058975;
	bh=r21zrjC0cu8fkEtzbp+OquPbFLv5aKu0owIpxsfq0u4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=gXNzU914iwKs9pY7IimDFkDhQigynyXM2RMjqLODwfowR1UNEzXlDfL38QuzrgTrN
	 G/NpmJp3cwPZ6fhj+h2aDkGGRpvvSyHzosqWhZA8P+wmsaB/HtGfPLon65EL2s1tjp
	 1ABoqSEeLQ/lJ2dk3Lw4h5nKEpYEswoLO2zv4oRrTkKIWkP/+Gjt92dXUBcqMqQ7YY
	 1vsjJ/0rgM40EujAGRO/lYo4PXjge55eFE+gwO6fj7L+Xg7SzdW2rA+eD3OSsSWFRs
	 65A1mNjoEx4Kio5m4V8LbkUxXoElfmDsZQd8sPbhNm3dgbKusKWgJqON/bJ6ZtdvFD
	 PIUmUDi3eATgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E30981087;
	Sat, 12 Dec 2026 07:02:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0AA02A06
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EE8F481E99
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01LkImwnq8p3 for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 03:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 235A981E77
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org;
 envelope-from=devnull+guptarud.gmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=glcqf8su
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 235A981E77
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 03:35:13 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1E0AF60F73;
 Sat, 12 Dec 2026 03:35:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 57B581F01562;
 Sat, 12 Dec 2026 03:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797046511;
 bh=r21zrjC0cu8fkEtzbp+OquPbFLv5aKu0owIpxsfq0u4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=glcqf8suiHfKG5R1a2DBoHbmUI1H7xyg2uhTXf0i7YlPPDuyJMyx9DK9a13Nz84WO
 c+4RdwFxlOD9Dk2KgRFwY0+aV3eZ/Itr5Im6//lTHMbm6+FpEbjxHSTmnQkw+S9Hn6
 VuEEdf2qhUOpELKbDJ2oWep74kVhADbOjLjVeFmZ8MQH4em9LSNmtkYxvatPHstOam
 tVSinMkdtp2qAvb95DH6JMUklUOr/ouGD6wb9CdscyB1B2FUB2djEFYR/VqiYPiIs7
 tcn2MNEfiB00vSee2f8UhnGEeSzV+nOm+pffi1zmNFOiPsrylfLJA0CAPsXQfI6rmq
 weY8z3IzPk+cA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id DA04652C1E;
 Sat, 12 Dec 2026 03:35:10 +0000 (UTC)
From: Rudraksha Gupta via B4 Relay <devnull+guptarud.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 19:35:07 -0800
Subject: [PATCH 01/10] clk: rockchip: rk3399: Accept DCLK_VOP1 parents
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-ppp-v1-1-5752d3cc0ed1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797046507; l=1205;
 i=guptarud@gmail.com; s=20240916; h=from:subject:message-id;
 bh=oD1yGc+VJa4A2rus0sRsh7v+H4ldZiz9CqaNYTt79M4=;
 b=f5tXIZ2prZ0Avr5KulSBjYCRBUaLHcA8cmayc5/hVUZszY+5l/lfpN8lBNsrbScLn1gHebhnH
 BFGnhN0ByZOA86tYE49ErK7/7e7B0/xV0cUeWD+xTqt2E4gaVXi39ui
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

The vopl node in rk3399-pinephone-pro.dts assigns parents to
DCLK_VOP1_DIV and DCLK_VOP1. The RK3399 clock driver rejects them, so
clk_set_defaults() fails and vopl, which drives the display, does not
probe.

Accept them, as is already done for the ACLK_VOP1 and HCLK_VOP1 rates.
rk3399_vop_set_clk() sets up the DCLK source anyway. vopb has the same
properties, but only vopl, the first video device, is probed for the
video console.

Signed-off-by: Rudraksha Gupta <guptarud@gmail.com>
---
 drivers/clk/rockchip/clk_rk3399.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/rockchip/clk_rk3399.c b/drivers/clk/rockchip/clk_rk3399.c
index 6e87db18be0..c5c9a691b2d 100644
--- a/drivers/clk/rockchip/clk_rk3399.c
+++ b/drivers/clk/rockchip/clk_rk3399.c
@@ -1168,6 +1168,10 @@ static int __maybe_unused rk3399_clk_set_parent(struct clk *clk,
 		return rk3399_gmac_set_parent(clk, parent);
 	case SCLK_PCIEPHY_REF:
 		return rk3399_pciephy_set_parent(clk, parent);
+	case DCLK_VOP1_DIV:
+	case DCLK_VOP1:
+		/* VOP DCLK parent is configured in rk3399_vop_set_clk() */
+		return 0;
 	}
 
 	debug("%s: unsupported clk %ld\n", __func__, clk->id);

-- 
2.56.1


