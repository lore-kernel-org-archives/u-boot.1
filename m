Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD861606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 15:44:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MQmOdNcK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 897B860833;
	Fri, 18 Dec 2026 15:44:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xcACEjxLPnl9; Fri, 18 Dec 2026 15:44:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE4C060884
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797608671;
	b=Iu+LV+qHKBIvLaNrvipyPDW2Ef0EYVgGfx7z6c8SDOyyVsPeVF2oM8yEK4M7RX4aKA7t
	 eOoP0sEpCNX1IaXg89XHNqCH74iq2y0k1BypelzrsyuQ/U1x4/8To7lg0ebHvY6yQ70c6
	 XxlDLuxaVwyUSwi+ICz43Zvr8eRm3c9dchqk272Uh/UniFff6tu7VFYslWLw2LMU3Wi1Q
	 TGy1Ybgye6lkBfV6bxDCqsPeaTUG6IE3yut10w/2a331iVSrFE2ZRlsbwMKBaAai7xdXa
	 dEf2jM3LM6I2FKZKvyDUP70abwX9Ei9XvY4DXEOHUMwpnA4b/2j9r2sZqer8Anm9iCQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 From:To:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=csa1XrQJi6dtDgd57c/t1V4z3d2I/NVSf6kMO4Vdtsc=;
	b=hxkM+Cu6y4/LGUmeF4apQ/JtcNFtJTUVDk36zZjqUBnMO+FXlirsbtVEy0s5k2ER82ux
	 AzitAjEi2ZTbwu8DBjf7//fS/QA1BVj0FYuUecKiCNdwqYtcGFgtL1+4nW51SUZdbh4BG
	 gu4xjXehRtVjgw38Icrx643eroeegO/Z9EnzNq7P/wchQf8qH9T5QBHCa0v3CpxJSJs0a
	 gfqeZj5BGLZFFvnrQro7ns5WeRIKv6RMnwtC39CP1BMa5B6lnnJH59UoQuVsyGaM9aa4r
	 aMFG512bG37iXx96NXvSkhHV3qi3DMKYUiqb3W51qLoC7BtI80/WPKGgPvM1LBShsYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797608671;
	bh=csa1XrQJi6dtDgd57c/t1V4z3d2I/NVSf6kMO4Vdtsc=;
	h=Date:From:To:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MQmOdNcK9QGRFZ0i+3vZoc0txKX+05195SBW9I9hSnaX526A2lkACW1Y5d7yRFJ9b
	 soYmKIRNo3njIr98bdiT1bNYGS8vq3VeU4zgNdu5ssCDFQWITwkf6SxOcbNm0XpfqB
	 iiz2gz9aZSOnPybjXt/S4vntQGfxPeVzX2mP5hF7H9oERLhdGjiRVGzvkkoFULDf1w
	 DbXPWbqo7doV7+vHzspbCrfO/auYRHwEi4Rbbota2uYI7oEnqjRdGKTl+xKx0Zjf/q
	 KPdPSAGO2KELMUgY92kNeabZD/DjyoG8UkNpDJEgRe16A/bcPMQhPkJXX/6MhAfBuI
	 J+KzJ/TFBuqpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE4C060884;
	Fri, 18 Dec 2026 15:44:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 84F30F3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7762282335
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0S-S2td1yFdd for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 15:44:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D1F8F8231B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a07:2ec0:3002::65"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a07:2ec0:3002::65;
 helo=pidgin.makrotopia.org; envelope-from=daniel@makrotopia.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=makrotopia.org
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org
 [IPv6:2a07:2ec0:3002::65])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D1F8F8231B
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 15:44:28 +0000 (UTC)
Received: from local by pidgin.makrotopia.org with esmtpsa
 (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768) (Exim 4.100.1)
 (envelope-from <daniel@makrotopia.org>) id 1xeYQ3-000000003er-1rlW;
 Fri, 18 Dec 2026 15:44:25 +0000
Date: Fri, 18 Dec 2026 15:44:23 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Tom Rini <trini@konsulko.com>, David Lechner <dlechner@baylibre.com>,
 Daniel Golle <daniel@makrotopia.org>, Carlo Caione <ccaione@baylibre.com>,
 Jonas Karlman <jonas@kwiboo.se>, Michal Simek <michal.simek@amd.com>,
 =?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Peng Fan <peng.fan@nxp.com>, Padmarao Begari <padmarao.begari@amd.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH 4/4] boot: fail if the devicetree cannot be registered for
 fixups
Message-ID: <0b241ad0540332d936f9953cc007ae3813123f9a.1797604151.git.daniel@makrotopia.org>
References: <cover.1797604151.git.daniel@makrotopia.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797604151.git.daniel@makrotopia.org>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

image_setup_libfdt() skips EVT_FT_FIXUP when oftree_from_fdt() refuses
the devicetree, which happens when the ofnode registry is full. The OS
is then started without the fixups the event's listeners would have
made, and nothing tells the user.

Treat this like any other failure to set up the devicetree.

Fixes: 33ba72700b58 ("boot: Pass the correct FDT to the EVT_FT_FIXUP event")
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
 boot/image-fdt.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/boot/image-fdt.c b/boot/image-fdt.c
index 222b9314b5f..a38113f7777 100644
--- a/boot/image-fdt.c
+++ b/boot/image-fdt.c
@@ -745,14 +745,15 @@ int image_setup_libfdt(struct bootm_headers *images, void *blob, bool lmb)
 
 		fixup.tree = oftree_from_fdt(blob);
 		fixup.images = images;
-		if (oftree_valid(fixup.tree)) {
-			ret = event_notify(EVT_FT_FIXUP, &fixup, sizeof(fixup));
-			oftree_dispose(fixup.tree);
-			if (ret) {
-				printf("ERROR: fdt fixup event failed: %d\n",
-				       ret);
-				goto err;
-			}
+		if (!oftree_valid(fixup.tree)) {
+			printf("ERROR: cannot register fdt for fixups\n");
+			goto err;
+		}
+		ret = event_notify(EVT_FT_FIXUP, &fixup, sizeof(fixup));
+		oftree_dispose(fixup.tree);
+		if (ret) {
+			printf("ERROR: fdt fixup event failed: %d\n", ret);
+			goto err;
 		}
 	}
 
-- 
2.56.1
