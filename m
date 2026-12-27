Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10998606A31A
	for <u-boot@archiver.kernel.org>; Sun, 27 Dec 2026 18:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SumqM8vz;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jqJVi0Xp
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78F0360617;
	Sun, 27 Dec 2026 18:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R7AZ5r1WZUji; Sun, 27 Dec 2026 18:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A82386060B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798396279;
	b=IaHEYUY1oNK5kdv2M9sl9p/ZWERnM6pQiTzbMdMiZEYoIeAwzFfN4VnCSGg7CxS2mXS9
	 fd2utx93y2FqctPb+0Tg6iVEfcNJ+78xSs73lGXrWZ/L55g/O0G88LAsLLuREAZtWUEBT
	 yd0wqPX4AYzOhyy4Xo2IMsax+WK9wI5KMRzBgZHMlAXVheDaCgoRz3ExfTw+TZn14vZ+/
	 TtND2XHsI6AZ3Rpf4IhJr24mIN/mxyq39r58eJb943zY0OIuANwfy218kkIeQR44Hn1nf
	 zWn5y+n0mAK61zneJVPWuctpW8mgg+kdRDyOO/cv0I7SSpfKbKp6WkBw2Y5RBr+IYpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798396279;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/ts08UUL6P2EbLWHFq3mRqGeJpdKsMt96TkhvGlqRas=;
	b=Ol1tW+OMZaDhGXM55Ahw+yvgqYZOGnYagOHGWV7Mg6MSQDwKcn1vQ7GRDj37j/4Sq/8j
	 8h4EfX1deaWeVjyroFib1hpkCnS+nUIq2+XCDW/NmKlnKwip5EY5CfI+pd2CY5hHmMlKW
	 TChxeHuDZ0YSjeAJQreTFemDtPnd+N2aDdrRM0Jy9A6o1+t68Djdu8pWGkuIpjT6z0+EX
	 tUunyEcerI1LXRMvUtkJG26KLFZCGTGxrBU9Qe5XZLNf8G4M/OTvWWyTgU+JASmWpcCbI
	 l1QMvWadpjx0bvXWY2MdD9+lbd+TB5lddnPA3Cr+hR++RfzPshL+H0NqLenHjq0Ms3w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798396279;
	bh=/ts08UUL6P2EbLWHFq3mRqGeJpdKsMt96TkhvGlqRas=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SumqM8vzNTwVg6ZPByYR/OUfL6XYedUfT/tcvg9UUHgGyJh1SqAWq6hev/2zceomt
	 j0AyOS0vCF68uqOYr2WzSU0NLK9pPbdYELIRFrRPeVoCDMhSpMSOPo8Zp5uuD8i1xZ
	 0G3tLJcEchptThq+sD63dT42k9N2rHRVeDRqpnvRvBCjoeDMnosD5hf37CG+zZaw4q
	 AwQDfzyvN7NDYsJCPK7Dr6a0QxZZP3jA+aOmYVh8sxwRrhpj+2r6wqUq0boQiiHBUT
	 V0SZgvT58ptW1ePBJ1RGQVkV6+WiNb79QeRLc2VYSb4uqypPcdjed3Xdfs3QRJPiga
	 nnRc8ZelQdRbQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A82386060B;
	Sun, 27 Dec 2026 18:31:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC99AD1
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 18:13:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BE22F40474
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 18:13:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bmjYjHcow6Ql for <u-boot@lists.u-boot-project.org>;
 Sun, 27 Dec 2026 18:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BF5AD4046D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::629"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=krzysiek.sokolowski@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jqJVi0Xp
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BF5AD4046D
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 18:13:24 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c56ac34384bso686287566b.0
 for <u-boot@lists.u-boot-project.org>; Sun, 27 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798395203; x=1799000003;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/ts08UUL6P2EbLWHFq3mRqGeJpdKsMt96TkhvGlqRas=;
 b=jqJVi0XpDLAMVX9+rKgM94piE+UlPXZZHzAS3dg5oBcOK6eyFta65FM6+zGdaLRo+h
 XrQB6TUewTCu+2Yhk4d+aVM4uwAr5XdoQRPN4E1MUnhrMSSvys2iKA/ylrfL6iq9+hMU
 3S4A/FKatWE9kj8rksj78xqVdWfYFtmWhLOocUPnibUqI5pHiK29fDJ+9ADUjW7QfmBR
 423p8hXa/qjwrI3Kob9PWk3cfIU0nGOT6+4QoOB3q6p1OPM/Sk99xNxX4hVu+ZoRcjZY
 FUkP4nSy3AQeKuGZCj5Ql2j4AYxTo4h0qiVrTY+92vSJy066NL8HJ4EmsEQYMdbrpdqd
 E0xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798395203; x=1799000003;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/ts08UUL6P2EbLWHFq3mRqGeJpdKsMt96TkhvGlqRas=;
 b=mcmso4RBQH32YIkIYAjEVrehI+yTGd3Qm9lok9wLVBQhUp6+iZ9YchBXEhQAs3zspO
 EfMVOCHAaTfa38VWDbAxl1wtecwSIIvstTqnpOdCnYXTRmTk6zaNyVexXm+9DwGZu341
 PQz4W+9Rz6+u99WO18cBKsr9Z1efWC2//DQAg1BajGbbbXHJyYB7piyBNEsB3cPTB2bb
 tJCLGIDhiTIvArDUi/Xmq/zIEOfk7O2G6/5AxpLAoc8qDavTXOC/UeOM9kRjTiF22UEY
 UTWZTN777HN9OQvFrf6MvS1h8YSn8yZbntrkkvpqhL2DYJ5Ez0EpVrCf0Jp2b6H/MM+G
 mPKQ==
X-Gm-Message-State: AB4q+uEM0X39ndhrA2GZCnu5spTVWkpjsqcyxrX/GEyVyVRHgWWdKFs3
 EsmVQL9Pjds8G97MqapQTATB/gygKcJC4fEH5YVJBllJVKV2mSy9wXS4
X-Gm-Gg: AZFdTZcmBvEMrbjER+V8zAmmmRrtRlxs+8AMtjI9FS5Ik2aJOGUNkfVvBugNEg73XeY
 7nLpXzRyO4C0ycxoX0z8QRIO943qdNW7ptsl/sxQ4j+ykwl+Hr7XKSEBRh3H3tCTBSOVI40nC5L
 VTPqMyQi8xdiPr2OJfmt+UUHzyVci26gLgysttqa8TcQ12n7NL+ATWt6+stbOHWVjIZ2/QUbep+
 QkEy5Rb6SSYrz3cLVEgTRoRUZ072gP5O+3vLTotSzzpc5tZkdQwBX2kTpfrRgaKHablavExPPsx
 KVXXpA6yY3W9ld2hATbZrkQP05hTKSexzUF/DRALrK37f+hq1YZQ+YdmqO/PzljXM8iZF9uFi5B
 Qqi8XqdXSbUjOa44Zm4GW6OCvP/tiBLbJ/LxKB2MHtgWU/U1DjEDU2do8kwY084OqHX6J8aiRIM
 li7qMPfEjpljPlf12SoPkiKG++YPxlADuc97U7twBo6cuPsDdd67D6ysBEBsF0yGO/3ce1eQoRC
 vDHnATL59vnCr2MXcgHMXw4y8lN/xybv/g8ZseBc6nksfY1kp+6F3UzzCaAhjdNR9VwClaeONqW
 sfEr2wQP2hwe9jrCFDag0sZVuX/LPepahqyfz/KnsvkgLCKAXdAJ2XDdBlY=
X-Received: by 2002:a17:907:2d08:b0:c4c:c997:8711 with SMTP id
 a640c23a62f3a-c59ea931b0emr1053451266b.38.1798395202865; 
 Sun, 27 Dec 2026 10:13:22 -0800 (PST)
Received: from [127.0.1.1] ([195.136.82.49]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a632c41sm694251666b.52.2026.12.27.10.13.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 10:13:22 -0800 (PST)
From: =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
Date: Sun, 27 Dec 2026 19:12:55 +0100
Subject: [PATCH] fs: fat: find files that follow an orphaned long name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261227-fat-orphan-lfn-v1-1-fe36b37bf6df@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNz3bTEEt38ogKgnG5OWp6ucbJBmoGBoYGBpYGFElBTQVFqWmYF2MD
 oWAi/uDQpKzW5BGSKUm0tAE2DXklyAAAA
X-Change-ID: 20261227-fat-orphan-lfn-3c0f00100908
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Krzysztof_Soko=C5=82owski?= <krzysiek.sokolowski@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798395202; l=3182;
 i=krzysiek.sokolowski@gmail.com; s=20261028; h=from:subject:message-id;
 bh=ZTYYVYksCrKiLIuU1W2vkKI4EIpN5NASRXvruOn1Kek=;
 b=AJngKmQZk6YHzkT2vlVca6u3enEi+Oxf0QOKETSBJmM7nneiF0i57lqTTAdxZm0DfmTIfehMw
 paJQMJ2fwTgB/bwMinSsMGsbfJTaTT2mc7f64YXeT/LcavvGEDUQtDo
X-Developer-Key: i=krzysiek.sokolowski@gmail.com; a=ed25519;
 pk=qeeCHf+lXP5Q+6LakjbiVVxxcDVYb7Op1WMfhoaK2T0=
X-Mailman-Approved-At: Sun, 27 Dec 2026 18:31:18 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A directory can hold long name slots without a short name entry, for
example after a file was deleted by something that does not know long
names. Such slots have to be ignored.

extract_vfat_name() reads as many slots as the first one announces,
without checking that they belong together. When the checksum does not
match, fat_itr_next() goes on with the entry after the one that was read
last. That one may be the first slot of the next file, whose long name
is lost then, or its short name entry, and "load" does not find a file
that is there. fatwrite does not find it either and creates a second
file with the same name.

Stop at the first entry that does not belong to the long name, and look
at that entry again.

Found on a Powkiddy V90 (Allwinner F1C100s), which did not start because
the device tree on its FAT32 partition was not found. Tested there and
with the sandbox on FAT12, FAT16 and FAT32 images with orphaned slots.

Fixes: c6e3baa565bc ("fs/fat: introduce new director iterators")
Signed-off-by: Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>
---
 fs/fat/fat.c | 26 ++++++++++++++++++--------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/fs/fat/fat.c b/fs/fat/fat.c
index c1ccf3077..6c84a4c89 100644
--- a/fs/fat/fat.c
+++ b/fs/fat/fat.c
@@ -1131,6 +1131,12 @@ static dir_entry *extract_vfat_name(fat_itr *itr)
 		dent = next_dent(itr);
 		if (!dent)
 			return NULL;
+
+		/* the next slot must belong to the same long name */
+		if (seqn && ((dent->attr & ATTR_VFAT) != ATTR_VFAT ||
+			     dent->nameext.name[0] != seqn ||
+			     ((dir_slot *)dent)->alias_checksum != alias_checksum))
+			return NULL;
 	}
 
 	/*
@@ -1168,6 +1174,7 @@ static dir_entry *extract_vfat_name(fat_itr *itr)
 static int fat_itr_next(fat_itr *itr)
 {
 	dir_entry *dent;
+	bool again = false;
 
 	itr->name = NULL;
 
@@ -1182,8 +1189,9 @@ static int fat_itr_next(fat_itr *itr)
 	 */
 
 	while (1) {
-		dent = next_dent(itr);
-		if (!dent) {
+		dent = again ? itr->dent : next_dent(itr);
+		again = false;
+		if (!dent || !dent->nameext.name[0]) {
 			itr->dent_start = NULL;
 			return 0;
 		}
@@ -1201,14 +1209,16 @@ static int fat_itr_next(fat_itr *itr)
 				/*
 				 * If succeeded, dent has a valid short file
 				 * name entry for the current entry.
-				 * If failed, itr points to a current bogus
-				 * entry. So after fetching a next one,
-				 * it may have a short file name entry
-				 * for this bogus entry so that we can still
-				 * check for a short name.
+				 * If failed, the long name has no file. If itr
+				 * has moved on, it points to the first entry
+				 * that is not part of that name, which may
+				 * start the next file: look at it again.
 				 */
-				if (!dent)
+				if (!dent) {
+					again = itr->dent != itr->dent_start ||
+						itr->clust != itr->dent_clust;
 					continue;
+				}
 				itr->name = itr->l_name;
 				break;
 			} else {

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261227-fat-orphan-lfn-3c0f00100908

Best regards,
--  
Krzysztof Sokołowski <krzysiek.sokolowski@gmail.com>

