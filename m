Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88B5606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=omR418m2;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dT0PNZy4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DDB9865FA;
	Thu,  3 Dec 2026 17:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6VREAjZ5P7HW; Thu,  3 Dec 2026 17:19:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D5D3865E2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796318354;
	b=b8iDNm1y2LqQNJ0kw5YffdCNBniQ/QwCtfMcEN6VbU/vzSXShUIuv7Ja/thQF84/twSt
	 M88nqHkckIedWS7xdCSQ0g+AMpi0gMNbLgdMOFTDTvthutmMXOxZCbb6awouoohSSKcdO
	 szpVZ002lHPZfRoOUiKPB8JwasE6kaLUILpq4xS6csc24nnzf1eMVfL3g5zEWur/OlRaJ
	 7sDPfEHH0zKDfBEb+I4jBmBRSK/l0ZSymtVYb6qo5d+AbYZPiZ/BXZbRJb4sj3em1bGd4
	 9+11RRlQP0I86aR1ntVQx3FMMja+52tqyr4gUMV8uXU7WjNbOzpnq6b4vj1iswn1ctg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796318354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=F2ze2ot8cRSvrm5WWA34Au2DJvYTzJ8+Wxq5XPd9CCc=;
	b=Oxdb7T0PmTwkk9DL7wjAi3huqgPWhQLCwfacyJYMvAohtCr42GDXuWUGg27gzhu9ehn4
	 gA/tPVoWckqQZ8TEK2aOIoGbWJ6epFNvsYBXxO4qoRwhlZdqkdtOkOenfzgxgkRkWazCj
	 OsAYHUa9mA7c8000bQBF7yTkNhVNPh4NjoeZUFP3i4hUK+VOg6PzEL9tS8cgcaOO33393
	 qEYb71UITntHOmPiU9c/bhAP/ppbvJkERJVmwejyGPZmoaE8zpUz9xpwCfGKc4QrjWBD/
	 1mWTxu17vhEWe6vgkrMuaablvGw0QraXuSjCz0OPhB1WK5Gh1JKftz4vaijqTfDH6Xg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dT0PNZy4;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796318354;
	bh=F2ze2ot8cRSvrm5WWA34Au2DJvYTzJ8+Wxq5XPd9CCc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=omR418m2ecuXD40Hx54vFn7+GzX6E4fF7/I2sf/sWco0qpDYB4szAoB7Njax3if4y
	 5i4TL9x7eIRERjNteKKeIAkHK1ge5QdZb3uhxRFT6AK8QS9O0op+0HyG/DOzBceSy0
	 ckuakOJuuTBzvqqkR9pgxb5UvriqRy5RFfmzmxHABgqEnOMnzm/MfLQiuhymSssKlc
	 TgRD73cy9yQbJXZQGifGxPdF5oGnHXvL0Ni2iGSo6l+P2bsz6GfnrQaOBnXUrktOuY
	 ALoqf62scRm7E9NFpCpO/fYV65ZWWB98OUyGtkfbt0KBInZfQGlUll88x16jM2l6lP
	 8OxuGrT5mlh/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2D5D3865E2;
	Thu,  3 Dec 2026 17:19:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E2082FF
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EAE786192
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5VpgrbJbe5xq for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 17:19:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6EB3D86060
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=dT0PNZy4
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6EB3D86060
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 17:19:07 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso84398f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 09:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796318345; x=1796923145;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F2ze2ot8cRSvrm5WWA34Au2DJvYTzJ8+Wxq5XPd9CCc=;
 b=dT0PNZy4rTe/LJG3z8Ov9gAAa7KkgNMqfzlJ4148FGLWyVx6R3wbM6CLi/roOV84m5
 I4zS5gs6c76wMzd+hja6jItjPZg7y3fAqFaZwm4Hi6JCNfl3X2EOV2fb4SM9lVr5SKwF
 jjdFvrix6SW0gHU/MX7eUcCerN7veVAQ7a3EY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796318345; x=1796923145;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F2ze2ot8cRSvrm5WWA34Au2DJvYTzJ8+Wxq5XPd9CCc=;
 b=RALVNvZ63izrN7AeTaiqOQShKeSVpimiwelXgXAPnUrYU5RPKf2b4+lBJmByABoJeg
 mUBzSIZ747kKNHDE2ujKN8pZPPfYHDGZ1ujdsA+Bo8gjAE1e+9AZL4iCoBlrg6IMmNhk
 LkDhxMQ8GyLWOFVhuzZAvaMIE0oRDNFUQFBbGhYVjAPggh1vDhiDPVVLMtMKBb2Ea04f
 +I1fpu5uTiJQJKTFctxq9wVh7fa6Nr6lN88Jj97wjit1wWtu3dWoInDLsS5AYMlSjKbP
 A67/TU+KJ71Kfv4jlzY99nAB1IdrCVOy9DIHW0RC8xjTEgjF4ZWPHPLlXUgdqgzeUXVw
 Q8oQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF7eOrmhep1cPqjO/MjEAOl/F9wotC36u3/uHMAA2JBgagF1DtgGfEt0npUhBZseO/mjm1gPfU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z85J0FJgguS3FQVqBe2IIJUeYXxTFeous/Xm5QMUvQNCcEEJo4V
 8q31EogAWPruxM2EJhlFZ77WGEUsmO78i80n4GjmNdB1AkN9oo1fKUT6Q10aiCc1Zpc=
X-Gm-Gg: AZFdTZeoeYcGhC/VgtNwN8Sn9Zu/Q0antHjMVlIYaMV2HXLVGLZC1h7TMP5OYlt1lqE
 p62FXcweoZ9/y6C9sCGh4ynXLgOV1h3jpt9jSqY72H7Ckt6ZaxXqg9wTTrrEGp9q6SDtej/hh9t
 1fQoA5d/VOeDOpVqfPR9GobJKJn5owsk3VP8SIwvZksQ1UbeWwhgztFKqihCHzp4i3/TYLjUBsO
 ssqQuY+hcVCm+zVjxGaGgMlYSfAHz6rBkJOL318mFtWCDAhKnkr7jcIT2brMEUKpop5X5XR3F8B
 E952MnKyD7vnSL/jbxppKMEiWstwZ4igkRpbcVeikjDw9cXsmWe8xPc4PeNvgxijohBKI8JINBB
 iXe/YCWCo78fMOwtI5d0wZcIJMnX57Bl/X0CWpSXa9ZKQ4yJCKOsIq/5IoOSDKS11G03tzbWD1J
 r3joxzCVH/sTqULb3MDm1cBvy2N3ffOCx4/ooNGGuRh9Uv0CCdKtSKmcC/z15Js3wWxt3cfpkEi
 8PU4kcN25/n7tlpaDv7gftGmbWmTlcd4RsvAF8Ru6OttWbCL4jPJp+xHuXaTqANWqD3eR6DufOM
 hhPG+zOArtiQbhJXaXoWlBjA+yeTHauMikq91bJ5YeqKCiMoS/rXrFEsgwHNkOYIKdcKJEFQlFn
 YvCkv0FwCAyGrSKFnuZVvsNK+HwhPHMWCxyzzx9qKd6VEXUD+hJGlX9Ks1Cj4H4bctvrsAYYapn
 8vWfMyISXnDGUOYOtcx7yAahwGig==
X-Received: by 2002:a05:6000:60a:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4cec7f28e9bmr6372934f8f.46.1796318345333; 
 Thu, 03 Dec 2026 09:19:05 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-14-29-58.business.telecomitalia.it. [79.14.29.58])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d173ab8e3fsm329012f8f.42.2026.12.03.09.19.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:19:04 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Patrice Chotard <patrice.chotard@foss.st.com>,
 Patrick Delaunay <patrick.delaunay@foss.st.com>
Cc: michael@amarulasolutions.com, Yannick Fertre <yannick.fertre@foss.st.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Sumit Garg <sumit.garg@kernel.org>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org (open list)
Subject: [PATCH v4 03/29] arm64: dts: st: add power-domains to sdmmc1 on
 stm32mp251
Date: Thu,  3 Dec 2026 18:17:48 +0100
Message-ID: <20261203171852.62649-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
References: <20261203171852.62649-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sdmmc1 node was introduced early in the SoC bring-up before power
domains were systematically mapped. Add the missing power-domains
property to align it with the rest of the peripheral nodes.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Link: https://lore.kernel.org/r/20260820091652.43541-4-dario.binacchi@amarulasolutions.com
Signed-off-by: Alexandre Torgue <alexandre.torgue@foss.st.com>

[ upstream commit: 4f454e51290d072fef58eca653c65dc1fa8c7d70 ]

(cherry picked from commit 188b75b85a9f6dd4dc25cc4d6b7298d01ebf5efa)
---

(no changes since v1)

 dts/upstream/src/arm64/st/stm32mp251.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/dts/upstream/src/arm64/st/stm32mp251.dtsi b/dts/upstream/src/arm64/st/stm32mp251.dtsi
index 9c63fdb5a885..ae36d703532c 100644
--- a/dts/upstream/src/arm64/st/stm32mp251.dtsi
+++ b/dts/upstream/src/arm64/st/stm32mp251.dtsi
@@ -1664,6 +1664,7 @@
 				cap-mmc-highspeed;
 				max-frequency = <120000000>;
 				access-controllers = <&rifsc 76>;
+				power-domains = <&CLUSTER_PD>;
 				status = "disabled";
 			};
 
-- 
2.43.0

