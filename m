Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94351606A33B
	for <u-boot@archiver.kernel.org>; Sat, 28 Nov 2026 23:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TZqeTZ8E;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UbQdcxFT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54D9D403B1;
	Sat, 28 Nov 2026 23:59:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s9p-Z1iUQFoV; Sat, 28 Nov 2026 23:59:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9C821403E0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795910384;
	b=eCipthCHx5TyqSN69jwQ+gzLTMTYyBb/VOrRd8UO1/nY3lwQx1rkyR79TQ6s0bVRUHEh
	 3WB8ZV+bfHYJR1NK/X18BdsOV5gwzWUR5Js2nmHBDuXqFZFmiXzx1DleXlxH8dGiaaySE
	 c5pcIbN84SwRoS/UXpSTl3S8nJcWYchCVd2TjiKanqWR2JdTkZyyQT7teZjdkqUIZ4sG0
	 okv5l4S3pylfcFpRC9txhC7fjgsJvp7Zw4sRTqUCuEKLGGZjWT/ScNqLiKm4nPJpb84Mc
	 3FPOLnPBJB60wC+yTVaKS3IMf1NOF/LV5iMjyY1j4QnGS+c7UXUG1JG2LBxoygQYBcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795910384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ptc/FTFa/fcYIHqMgHToXrGbX99hJe3X5hYF3kerVU0=;
	b=KSU/jHqKrRnj+SHKaLG58UGOi9gfwg26wIHlBXgZuZCaS8LYYLctzpH+grLYEY8TCCGF
	 lF56nsuGZ1YUHJV398ZFfJU4/CeR2OlH/renJXDLc/YdG76tY6xigxVOdMTEKu8apbAns
	 CqiezLQR7pivdOi+1YI2YZ4e2pmDqUnqd6FhrF/9a0MU9nDGBDoIml3i5a3hJaoQMP+Cw
	 yZhWSkxL6rnZPsfEIQhUpQQqrFqZevviEc4mXpf6X1nvdZkbDhR0zf5rTtZeIMQU7xoUk
	 Hxu3gNualLvG89j1hWFeZxa/IPOYKlOb5LNUsCBkC1h2HLPpxml9VdiAI3iMmL7ik+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795910384;
	bh=Ptc/FTFa/fcYIHqMgHToXrGbX99hJe3X5hYF3kerVU0=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TZqeTZ8EGGOghE3tPbCJkauS5EGhgYPpZWkgv8WtKrxsFsmYczRkrkr4IPfdoT3jH
	 iQ18zNxLtXwZeBHFe6ufkoufq4XKBCoyfhD1QqHNQqGsw5qtV9rihnbcZ2pVf3cik/
	 x4psQrFRusOwYVHPEFHvnwjBrGyBsncxqO5SnK1zGsrH5vI5iPdDuLoDq2ep6edm+X
	 7P8C/sA1jjwhO2B+vuWY+cgM2AaMSDgMXP4Qv0SzHgpS4XLQK2lr4ewmEqJ87i7ELA
	 AzNcIPQuNd0+Ez8uAdZRbcVQBAb+xUjieYHiZArOnP/ZzmBl0qFc8AZGH4/SopeQgZ
	 oA9kYJM3F2YRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9C821403E0;
	Sat, 28 Nov 2026 23:59:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C7B8949D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 23:59:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AD44240093
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 23:59:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6ls50snsSJyA for <u-boot@lists.u-boot-project.org>;
 Sat, 28 Nov 2026 23:59:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CB2014005D
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UbQdcxFT
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CB2014005D
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 23:59:42 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-491846221ffso8118621f8f.3
 for <u-boot@lists.u-boot-project.org>; Sat, 28 Nov 2026 15:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795910380; x=1796515180;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ptc/FTFa/fcYIHqMgHToXrGbX99hJe3X5hYF3kerVU0=;
 b=UbQdcxFTJVvMznLzs51DqHa1vh0fb3GKi9KtgORDhKgtVKX5Ue5oqjGVhGgm/afuwD
 T12OjmZs8rDNSb882bVpSO24gsYORmzHkIUdAiqGqH5Qqq+usMhVF/hPnIlDeQbbe29r
 hM2TcCBGv9pmBdJbcOhbem8OdDyqLPNEJK/zeqLTTRmtZ0KlTZ/lD/eZCR7VgADSvYG1
 ycS4sEweSDtkYdWsD7Y6hBthYdqqE1YKlkm7+BGKHCF+7IFkwh+mDGuDl2uxKa+LmJqa
 z/q3a22iduG00z3FgQ+BINATKn1ftNAg4yfKZI8ytdK/IPXBM34ZNFkhGatW7phHFWP1
 KSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795910380; x=1796515180;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ptc/FTFa/fcYIHqMgHToXrGbX99hJe3X5hYF3kerVU0=;
 b=o7GvSx2ctrnSNjznjTbYyQXBCskCMNDJ5JH4Mq0OWfMLrH6DMqgfZRMy2IJzUwH/px
 5k7IlNoUzgH6vftKd56W+fuoamOsOyT8b+c+z7TUk58jd6/i2eStjq/98shjSIVxDiTu
 ER57jOZK1J47o7cN0Ad59V9vKDb6ugC0onIuN4hUlGwbiD1iDvHZdJdjgAcgvSbC+G8S
 nCUiA1EkrUjkr+iZeTwuA9rpTanbODQilP5uR2+m3zDMryd4azpl6GoBfi5GFioGhdh9
 CvKZI2Een6wu/uEnBn0ZF4Qx8HbR4+TBrw7c6FhuLzKxDmokcEDGlA3amvopZDQL62kK
 rGDw==
X-Gm-Message-State: APuU4Z+TiZXyMYkqz2JvSjJcejQC/7IHmO5BelRzjhEUeoXqXEcczzPp
 YWL8uigkY1WgN50rdsvtueVv0295BTRBxWOlJgGifSQqdW5cX0M/YjGzwSFlNY1x
X-Gm-Gg: AZFdTZfAhsGwT6dZLDQ0IU3XmLXfDJKGPR0tPGNDaqlChJrBrS7d2OVwH+z6Pac982m
 UdAz0heyqsdNbpgSw63OyoaU+8sN4GYnlT6MORDiMmeSH+/53D2ahASWMmrZ7BxgUTzVpMCuGSf
 HZFl8sP6zLdRroq7GtAFMBPZoP5xyNplfUIHmRlrBxTo4LgonLiIK8RlBn9PVDMCo4szRqo+SRe
 A73xCFW/zHdaKItyCrnlypd1BW8QD4ekVGaep/qcnk+Yb61yN5Ot54UHQ5djps15GMwjOKyHwrE
 BZONbnNibl45NJrThITPcF7thwi+JqP2YnBOqKts6PxkTodFM8QNQB/WQR3GTL9B4Kaj2f/pBHe
 VCftmQ/stc/DbSO2ZO9+qEKKTed9/17IV2ksZHuTP2osDqepQtP+nRisFPsTi9MqiwS8W9uXBAq
 GsEj8clTtglx/d3EI7P61Pohj9XQ6oP7H5kzDTLibClKYSZBPiEOXugIzly0rab11WZitb2d1Jm
 xrQJW8Rx150MU95e5Bm6lUoL65GeH2W2z2WPU+YghYqwpvSgH+OPlYt+jS0ORBGe2syo0829S0k
 RfXMgLsRC1BxbRejEc/kxPckxA4kHPkm/N5jzEcGTEyOFDl/OV+kLWg59HtmwFajNsTMowurGfK
 dT8PMjn0e5yoanGYTcQYgZ5xGgAJiAA17gk8K0Tn9fLGpSDZFEmZbTPV5sT8xERs+Xgg2D8tzij
 NSU4rwF2ScjReXqfwP41zh+eLlGHbJKADUfhpzVv5i/j58LtRl3oKD
X-Received: by 2002:a05:6000:4013:b0:4a7:d4c9:ea03 with SMTP id
 ffacd0b85a97d-4abaac57bb5mr53219181f8f.6.1795910380195; 
 Sat, 28 Nov 2026 15:59:40 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz.
 [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b8b7888sm55800372f8f.42.2026.11.28.15.59.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 28 Nov 2026 15:59:39 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>,
 Bin Meng <bmeng.cn@gmail.com>
Subject: [PATCH] Makefile: Find KWD_CONFIG_FILE with $(wildcard)
Date: Sun, 29 Nov 2026 00:59:37 +0100
Message-ID: <20261128235937.98715-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Building u-boot.kwb or u-boot-with-spl.kwb on macOS fails in mkimage:

  Could not open input file -n

Using echo -n in $(shell) is not portable. On macOS, /bin/sh
prints -n, causing mkimage to treat "-n" as the KWB configuration
filename and the real configuration path as the output image.
mkimage truncates that file before failing. For configurations in
the source tree, it is a tracked file.

Use $(wildcard) to find the generated configuration and $(or)
to retain the fallback to the source tree. This avoids using
a shell altogether.

Fixes: 6cdd177ca909 ("arm: mvebu: Avoid generating kwbimage.cfg in the source tree")
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on macOS 27.2.1 with out-of-tree builds of turris_omnia
and sheevaplug, and an in-tree build of sheevaplug. Verified
that out-of-tree builds pass the same mkimage arguments as
an unmodified build using SHELL=/bin/bash.

 Makefile | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/Makefile b/Makefile
index 02998e13932..fba78ba3525 100644
--- a/Makefile
+++ b/Makefile
@@ -1739,12 +1739,8 @@ MKIMAGEFLAGS_u-boot-dtb.img = $(MKIMAGEFLAGS_u-boot.img)
 # other boards generate it on the fly during the build in the build tree.
 # Let's check if the file exists in the build tree first, otherwise we
 # fall back to use the one in the source tree.
-KWD_CONFIG_FILE = $(shell \
-	if [ -f $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"%"=%) ]; then \
-		echo -n $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"%"=%); \
-	else \
-		echo -n $(srctree)/$(CONFIG_SYS_KWD_CONFIG:"%"=%); \
-	fi)
+KWD_CONFIG_FILE = $(or $(wildcard $(objtree)/$(CONFIG_SYS_KWD_CONFIG:"%"=%)), \
+			$(srctree)/$(CONFIG_SYS_KWD_CONFIG:"%"=%))
 
 MKIMAGEFLAGS_u-boot.kwb = -n $(KWD_CONFIG_FILE) \
 	-T kwbimage -a $(CONFIG_TEXT_BASE) -e $(CONFIG_TEXT_BASE)
-- 
2.54.0 (Apple Git-157)

