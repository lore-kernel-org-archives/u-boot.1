Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEED5606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 13:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=e5nRJozP;
	dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr header.a=rsa-sha256 header.s=sartura header.b=Msk1gD+O
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5F1360AEF;
	Fri, 11 Dec 2026 13:38:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4g33TmHUnkLO; Fri, 11 Dec 2026 13:38:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E1C4960AC9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996282;
	b=a+LTjDbo4mlNqQT8ao4UDyWp4JvPyJIGgVeuO7xZ6PoEJSnD6FLzzwPUx4ef06AOZ/hq
	 fOuIYvTWAPOEipkLaxVeB4RydaYizvFKUmLvxFr6e3Ynp7JAXApelwGdixa4gU0qUgEin
	 L+nz8m9uLJc8RtOeScbu0OJ3jlwiHaYRbxudjD1yNhk0miNkH2Tu8ZqoHjsbT4AxAa2tc
	 3QzX0/HgodDg+qr3/Rxp98CPP7AZLVRhY/Wgq/xwTVSSSnhknvIJ6v86dSUik0rUM+QFt
	 1/MPnSb85pcBVyTj5JZ70rWlATsiu4suF9wtPZ4YuRCeqUigmp4Z0H12qbAi0zzlBbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ubnvu7GRENOAuXu5/CUFXtQvQPK4pBqP2nY7SSQ8aC4=;
	b=siz6R5sbZTrFXkfo9eIYzz3vn/52a3Dez/lVBWzSTGxhaPfwt7vNP/sXGK89e7lGZjEc
	 5RKMYERTBMwY7Pfy821lkidTlma5AWMuA5aEqTRZ8cdIaYbXGmPDngyT048LnLYybhKfN
	 nronhN1xjgDGx2V3RVKjzRCW4UNYjhyfzmN/NStlE/zxoNIqqYINL7PGgeVKfYU8OMHDo
	 1RiM7U3PKTDYFEV/AXjUjev/FoxHxjI7viBwkO7T1to9zC0KAl97NiEAKEy+bmb/6IcRI
	 K/BGAMesvLEIZPtYYstSTvDjsmt0TGJLv3tHYQO/qg3w+vwMBSQ7KF6CMs11qJu2QDg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796996282;
	bh=ubnvu7GRENOAuXu5/CUFXtQvQPK4pBqP2nY7SSQ8aC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e5nRJozPRBihYDJboZlq1/H5LxtGGqA79/TR9E/4fF31mZOvjSvk/KAIajjAzgX54
	 YYTDlF79HkbZvioxWOC6n8XIZyWOaXCJ6uLU4C3VQ1RptQ7XTvlcEjXS2VGGcKIAgZ
	 evTnG71h+3q0hlUSqGe28WVXnNhCFx70XCFSgSSP7j5CEV+19JEAa51E13UPaoqwr7
	 IBwzS6OC0EC26f6i7hgBx3y0V2yCfqipWGNniX1762pYS3G8ZBaP7vLOX3JS8jVupf
	 P8yqYFKjnWFpSZg1weqggPfxAesV8rCndGJ5hIaVhBZm71XZ9z5f0HTsGN/nT+oVck
	 m3rpSHEsciECg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E1C4960AC9;
	Fri, 11 Dec 2026 13:38:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B58EA36A
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B400406A9
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DBKaGODilkTU for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 13:37:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 83735406A6
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=robert.marko@sartura.hr; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sartura.hr
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=sartura.hr header.i=@sartura.hr
 header.a=rsa-sha256 header.s=sartura header.b=Msk1gD+O
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 83735406A6
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 13:37:51 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bc254f61cdso6071125e9.2
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 05:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sartura.hr; s=sartura; t=1796996270; x=1797601070;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ubnvu7GRENOAuXu5/CUFXtQvQPK4pBqP2nY7SSQ8aC4=;
 b=Msk1gD+O5c3ju0OH1ZZcwdF2UMlOuH8olzQ4ObuGcjrpq4DkipKGAZTlu9zaLvAXn5
 kQzagL3D042vkdiau/D0e8CzPCqwHLPBVu/9xMjv+WusahBNEeQC2uUxis8rQB4VHTUC
 mVE7NN1cy9KNzwjzYd/tpFsJwTV7xul+evzGtolTZTJ6YspONM03todk1DOeGO5FCkMx
 QndaaDHw/vfew/OQa1FL7r8QSZ7PS6I9giDYLDPJC3Lc3BLojON399IczzqGXp2g7/gG
 YCtnd0D3/5/TpNlx6MlcK/ttnslvXgEWthfiCYqKTw6lFxrUdX/1WFTwVYNcLTGYEtRP
 l4lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796996270; x=1797601070;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ubnvu7GRENOAuXu5/CUFXtQvQPK4pBqP2nY7SSQ8aC4=;
 b=MCgLyqLIHWH1PTq4dDveJAYKU5oG63cb8dWm4BNLVCCudqlekvrF3/bvXwrINagEQ0
 id7c247gUYqbTNfpbgmOw9ayVnQ2huCXX/Odgf+7gjgI2iLSUAtwGPJGt9egviBk6ivL
 1V1wzuUfdFUc5Prtx9aROsFKRHKkJO4wnqwqs2k+cThf+POzkv9oXslkaIwzBvQmYQEM
 Yk80L0E3Ii+IoKEqfhhbapE9sCFbiaKBIye1a6gax+dihiZKQZK7GgNAhE6hN828LHDm
 r9d9hLdvgcTuUKN++xILVyaBbRxw9XUrnwU+UXHFUyCNH3uocuLI+KpWwQ6uSzjjha2l
 GKcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGLeEIamruok6ekfxx8BXNUifu7Tlpskh89ZEq8fF+h/Wb1e4W2umzRh2WmOtC6t2xJZiWuJNU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8PRcYJhebodPf78YfbcTS0jn3g6RoJOWDAVA8qUTQbCnNQwrX6
 1CGN3ZB0HYa5C/8agvYiqjdrp+4IidsA7a34LqWbwXklh2ZVvQynzMIA1CcDLq6YOoU=
X-Gm-Gg: AZFdTZdjfi+9Mj9zxrOzfv9668J/uSYGHzxgPcSu3HCVu8+geY7scUnwisX4QZDYKUA
 FMssgyOvtdt1olAxxSuIICo2aYQZXkTVr62uIUSsRfvUKUxFvrslTS/k6GXlGU0BLgl0/XWn9/s
 q2zgzao7t+0D0Gy+3lRfOQYYuZNSOMAkYPstxeoybAfOy27hB6hhOgCkxX6t4bLFwj/B79IojDw
 FT/9RmE/sOaUVu/UBk6T6foLqun8T6BpaN7hi92D/jjkwmrnHXYw2svIB/1FB3KL+WHnVGAyTqa
 p5c9sC6XgzcNHkksSncPrmqZU5BBIYO2h4gNYbVy2XwbdxVxj1l6q0DBZXphrN7n3uEJsnRPLTn
 WaVwOIWAOjnaxB/y0QmWxDNLz+mJk5uPruCdJYwnWYN+ifVfZLV3dLI2cCtwBoGJRhmhbU2+KcC
 0g7FOKKDi3AdKKo3FpGXCWPBFQuO+H1CwyjZsVc0wQTztLGaeV0+laDyEqUEOjjyNbES4RqqwXz
 3UqXXvu6sVcLwu7b1M9TZgaGKwETuuPLpH19qPuZF0gg1elhrVDRnssz9jEv3VAp6Tx6XZ6JKNe
 1SSpq5ZyJmP8BFBIXYfsyBHT38OcWz8IO4dtAk8nGc1iidtqLJ00fCePeQVLf7a+MpYfzr74YtJ
 rqW+Iwjb8PCdYwU+EPKB1fu9/77ClTVi5zUaAPxXNsb3sb8wu1CFEKSuL2OJQRZDjDqeYhfadVm
 YmbQ3fyblKgY6RsOtSSdSMZ41MFGyoEUmcCogka6/H6GIq
X-Received: by 2002:a05:600c:4691:b0:4bb:db77:2a5f with SMTP id
 5b1f17b1804b1-4bc27ba6137mr51454755e9.28.1796996269925; 
 Fri, 11 Dec 2026 05:37:49 -0800 (PST)
Received: from threadripper-fedora-workstation (d-zg2-143.globalnet.hr.
 [213.149.37.143]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a469c03sm80647865e9.5.2026.12.11.05.37.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 05:37:49 -0800 (PST)
From: Robert Marko <robert.marko@sartura.hr>
To: trini@konsulko.com, lukma@nabladev.com, hs@nabladev.com,
 ehristev@kernel.org, peng.fan@nxp.com, jh80.chung@samsung.com,
 tanmay.kathpalia@altera.com, jerome.forissier@arm.com,
 marek.vasut+usb@mailbox.org, u-boot@lists.u-boot-project.org
Cc: luka.perkov@sartura.hr,
	Robert Marko <robert.marko@sartura.hr>
Subject: [PATCH v2 07/15] mmc: atmel-sdhci: include arch specific clk.h only
 for AT91
Date: Fri, 11 Dec 2026 14:36:25 +0100
Message-ID: <20261211133730.975206-8-robert.marko@sartura.hr>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211133730.975206-1-robert.marko@sartura.hr>
References: <20261211133730.975206-1-robert.marko@sartura.hr>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Microchip LAN969x will not include any arch specific clk.h, so in order to
support it only include <asm/arch/clk.h> when AT91 is selected.

Signed-off-by: Robert Marko <robert.marko@sartura.hr>
---

Changes in v2:
- Patch unchanged.

 drivers/mmc/atmel_sdhci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/mmc/atmel_sdhci.c b/drivers/mmc/atmel_sdhci.c
index f3a030ffde5..2b6d64d1425 100644
--- a/drivers/mmc/atmel_sdhci.c
+++ b/drivers/mmc/atmel_sdhci.c
@@ -8,7 +8,9 @@
 #include <dm.h>
 #include <malloc.h>
 #include <sdhci.h>
+#if IS_ENABLED(CONFIG_ARCH_AT91)
 #include <asm/arch/clk.h>
+#endif
 #include <asm/global_data.h>
 
 #define ATMEL_SDHC_MIN_FREQ	400000
-- 
2.56.1

