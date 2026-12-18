Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80AD606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 23:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IAHZnTvy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Fnx47rKD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD04F6105D;
	Fri, 18 Dec 2026 23:52:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YxTfz7ggZQhN; Fri, 18 Dec 2026 23:52:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3402961050
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797637942;
	b=p5Q2vlo8SH8GdVyTukjVS9el4Sn1Bdz7RLCrJjC4mHXQ2m/199GhwA8FWBEDAn223e3j
	 yjh4tYWja2huNSh01nwsYPjOMTnrxzqaWu2E5NzaHLcvj4vDR5swt/zy8f+V6j0/YapO6
	 SOv94VYBxfmLFPqEQiLUi59EIXp9nvfROk0Xax8wlMSqDMGcNVLlFOy9XpwImpsFtEDQ/
	 +OkVXUZyeKGTeBDg2nv3hyrU5rQl7fdO5CAEcStPLKvO4atqzY6ah6OTU99bv6ImScBW7
	 EDTUmet1MhMr4ZDcuQO+77V+j+4yWaDoBm9tlvXu/BZtpjecrwo4S+Bem0xaf2nfFkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797637942;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=deS6NddhwIdQtqi5ocubcJCgTVMxz2Kz7KXy6bE8o90=;
	b=oYjvm96eFaylpHq9cmY3OVQCEgaTgsutd7Txsjwyjn5cDHF5E974FaeA0DPZmQri7vaI
	 RcRfPqy4OI5leYBDcvkAkBdte6ABgua8wEJhD3FVHggneoNm89Amshjfhu9XsaGbI6wNA
	 oEFZ1u1jUgJv77f0inO3AAkv+08wPZGk2vh4d3IVtytrtduAHZhUxAg8LcZI/HUCBubvb
	 KgBwcMwezrZqJ926qncAgq0WqUs076H9o4LKoiVstzMaNsgPo6B/6pRvr+V01ELArGJXO
	 HJ3CHIUxiRqhoCpB9eIsfxs6UQiAWyFkeNQKB6W9oGWAl6BLTKtpKDuKNK+E9f+czmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797637942;
	bh=deS6NddhwIdQtqi5ocubcJCgTVMxz2Kz7KXy6bE8o90=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IAHZnTvyGYuCXcnpGrslrQT6dWVamA7Ua8yhuvCBqoF99Fp96Fm6PID5gMuyESh4Q
	 +F/VMTh1bqan+LAHc678IMQa8hb/fysss32cMP7MnF0ebwUC2/aTSUhFbh4HhY61kc
	 xFmhxvWraJ6dWwVFHIA3jg+qkqSi9cSVO+HNMQPlGu2XwVSHMqhxXPu4iLdhSnwI4Q
	 RtiLw+z5annp+ytPfxqXmuqJgZBY8cnuaFMv+j/ecL+RT4vqGE4EnsLKJwMpaFBQPy
	 dq8SYxpeJ7x1iue/MFVUYj6z3iXf0imiZTVBQ/UsYC5dOvHibpLevrNsS55xQvi8yv
	 GSaWWUmu3SLrQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3402961050;
	Fri, 18 Dec 2026 23:52:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0266C30A
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D5048821D9
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5u9_E8jR1k-B for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 23:52:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30D32821AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c30; helo=mail-oo1-xc30.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Fnx47rKD
Received: from mail-oo1-xc30.google.com (mail-oo1-xc30.google.com
 [IPv6:2607:f8b0:4864:20::c30])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30D32821AC
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 23:52:14 +0000 (UTC)
Received: by mail-oo1-xc30.google.com with SMTP id
 006d021491bc7-721abbc688fso938748eaf.3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797637934; x=1798242734;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=deS6NddhwIdQtqi5ocubcJCgTVMxz2Kz7KXy6bE8o90=;
 b=Fnx47rKDHqCvRWURnjulls0sGlH8TK7wtucsTrmcM95q4iQ2jqxZErb4dZjyc+NZ7G
 QyqWZNloQM7dwjzpIdN92ogy5/Ax+1a9MsV+zcNm+oIFiEYFl8NzwDWiuYqVFzVy0mmk
 3gHra/Dc6qP6M4VZzhK7sWdpYPhtXwPvsVFmUv1CcdJ14iSf8VEUc+8QsYz8ykZ4Fzen
 8rpRcMCiQGleG7SMXZwZbv/Y2UjdoGZmO9KSsYU1Alka8CcprTqPWUHH/U6h/3OJBawg
 i7m1irZEMkZSRYRVE8z6x+cw2D1uCsWbsIDyv9jGJJlXU2uEz5gkX0BZWM1hu98s4cb+
 EL1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797637934; x=1798242734;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=deS6NddhwIdQtqi5ocubcJCgTVMxz2Kz7KXy6bE8o90=;
 b=e1aCIElPX7VDfjG+5n/54/CJo8nNEWASK/RYUbU+nQQuuqzs3fhTMjwpbtabxY3xeO
 UOeL6OWlyZ+tXGIGiwLm/L5ztF7ti+WROpRj3g3VmppJpuMI5/udHafvcEQ7MwcCRlox
 eYv8359iZf8OoQtRu27D1J09Z5k4E8PttlHa9BsYnnBLc8JZEt9N+j5LQQRGQ/ArfM96
 87HqX9Lzo4STu7Oywi5m4YZE83FMB9hF6joBp2uPX/XIhfvmWGTcBG3zLRZXSOy3nbAg
 UWo1ccBwR5GLAvVLsxlg/8H1F+IxZLVFenqG/49a9dB2SARCe3dq3155V86JhPJywuxl
 Ya2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHZdz5flNXOzkIAC5QSjixQ5EmN3AtgevUv9Gk9I8KEw5OC/X+3uG89hjDvdfBnnRRCLSueA88=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEroKVKW968GQMS4/8GCavZ+gCH4LMsKL8Dg4hKBIA0P+Uydqke
 nsACzpInfQxKiyIYPHgZsJmua+6fWOSFQV0hPx9ihD1RFTK+Fd40JPpMZtUwmIj0Oxw=
X-Gm-Gg: AZFdTZe/3QcQHQpz9+zZ9FiCMpjGfyZzVoE7cRLfDADkT16RqMCrZf1/2zjXRIakwg5
 skogQP9sBJAj/N+6s3+N9mu8EWeQon+wN6yV/Nb4QksSoYeG042FaTje2qdVaYeykapNtmNkvVr
 ot6VgCAv/Cr/JTCH0od8wInB6StDubPOLx9VaZj6En67nE1JwGaPiBk7cIKG07vLXbzjf5p8VcN
 9B41WgKJmNudC0xtYCrMDbIylO9zNo0o0lUhu04NaIoCGVntWTfN8A+aq2ROUrWYL5RimmYdLGg
 Q3eOwK7e1IKsZPAkh4j3ObY2zjuS5wOCLtuipd20PG+/siw1RmrEWGXwKTkiiE++jF8QB1ZbRfc
 uAK+kgGit41SbHGKytJ8Bet1e1+Tb7nSxgd228kYgaKvAW01hji76a+V4/yc7uY3jTi+us3hYtE
 19aZRkcDdJwN9y3eadOqCVX7aiMArTKluif6XImMZ5XmiqIpKDDPYD9xeIgtYrsBGny4TFqc7oq
 VU7uI4GMDJ17drxAKHrxv+5wRkoB3QFCTkbygTOu4mG4gjfwVRbCF6cV9sLgXdJTff/iB485M82
 kDIuudOyFfqcfCIwmGmxtRAjXSmtb5ZR7Ouaw42q88Li0T/98TLd0tE=
X-Received: by 2002:a05:6820:1386:b0:71b:78f0:73b6 with SMTP id
 006d021491bc7-725d9183cb0mr5667717eaf.48.1797637933959; 
 Fri, 18 Dec 2026 15:52:13 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:acae:9385:7eab:d88e])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-72e5827905fsm236235eaf.0.2026.12.18.15.52.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:52:13 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 18 Dec 2026 17:51:43 -0600
Subject: [PATCH 3/4] clk: mediatek: show an out-of-range mux selection in
 clk dump
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-mtk-clk-mux-index-check-v1-3-5923f0b60818@baylibre.com>
References: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
In-Reply-To: <20261218-mtk-clk-mux-index-check-v1-0-5923f0b60818@baylibre.com>
To: Lukasz Majewski <lukma@nabladev.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 David Lechner <dlechner@baylibre.com>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>
Cc: Arnaud Ferraris <arnaud.ferraris@collabora.com>, 
 u-boot@lists.u-boot-project.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=909; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=FsJR4NqQ2pxQn9+mnCK1mdgeAyTAGFIGrL8EOsjo1Ks=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrJccfeRKAicT7jChk8Z7riKk92mupuIKC9PHze
 +W9oWgBlZiJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayXHHxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AJ1YH/2UqPKn+i3ddhJMPX8QgJJiDg6FrLs9JBVgSk7r
 5JtccLtvLH4YOFkSixaSJj6p6+gk1s6i0q9aG68F306s6XgOAn72DxBA8gD7TQh4ZTjGO+ZtP/y
 /ucla+32tgubHPRtmpVZNU0It1r1sO5IBNiSL4OGoQkMB560k3BztGrSvH2iVuNpwRGeMe+Fk3I
 fLpjRXnglghF4IqxXiqhSsIfWNWo1zS28oCFkwEIRf3V1iX7QQM8xh+8APWx0SOjiTqQsa2rp9d
 0gTUmWd1NEkdfHTMKmG2KdXxuD9VyM3AafxY4b1O2qipjTdx5T+09QshZquMXmbXIIUM4QeLMM5
 /KtM=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Print the mux register value as "*invalid-<n>*" at the end of the parent
list when it selects an input that is not in the parent array.

Without this, clk dump marks no parent as selected and gives no hint why,
which is easy to miss in a long dump.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 drivers/clk/mediatek/clk-mtk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 696ff46ef4e..799eb9393ea 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -447,6 +447,10 @@ static void mtk_clk_print_mux_parents(struct mtk_clk_priv *priv,
 		if (i == selected)
 			printf("*");
 	}
+
+	/* The register selects an input that is not in the parent array */
+	if (selected >= mux->num_parents)
+		printf("%s*invalid-%u*", prefix, selected);
 }
 #endif
 

-- 
2.53.0

