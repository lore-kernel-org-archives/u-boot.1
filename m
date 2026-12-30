Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EECE0606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 17:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B2Pejjlz;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=eGaSIKCE
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F62B4055E;
	Wed, 30 Dec 2026 17:38:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l5a-1efOoSjT; Wed, 30 Dec 2026 17:38:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6604F40292
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798652306;
	b=UpgvWgNxLnYKRX7hS20C70WodGiKOThTqS0W/lBHTcePb6vW73RM8b+uEfzQl5F329xy
	 M+JnIdj6LgkKZc8qkvv6vMHIk0auq+G1IutAEkv7Vse5jIzCI9Js3IxSGRH2mnYx7RQHq
	 UHJbfW/d7OJFnhlnt+ExYNjYdIi73s35HKsijbVyLnXvLp/UNXuRG307qkbexePrfuLnb
	 mBmXYgx0mClB3AYgQlonLXnvPily9Z2uq34mEctecfedSCnwcSWq8DL0bQbxlpYixafK9
	 XS6bCvFL5IRHqG8s2pEra70xegkIGEEuAr1Jl0p0GK/RCqvTFGtKMETo4QdUrv7s9eQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798652306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=4Cu5E/mH5oXe2Bq1nXfkzggEIvs8OCdn6vCzLQvk7AA=;
	b=ibRlKh4Xj+Zr/gzvedGyyY9YIydzCvL7KtwXojFLRqi/XkfvVt2SG1Bh/oTOgTLeyO/C
	 gJtmKCNarNU9s1TScUOGLhUzLiMrfkZsTLPHRKXB4RaQb/j2SRZ2O6wi94xK2ysYxRQgl
	 3ndBIzfq9S9NGnRDQfL/JLnZFcR5UNl1sirpa5bWrmqUCVeqn9vF9+9ryh3o34hE9cWgN
	 JSUMkmB/1UG6/w9wwyn+XR/SsKHKBDMpYNWDLRvDdgB/8jwyMMbgVNF3T/WMrxeLur66W
	 b3Ku2R3DF8vbe5Opq+KwcAelnrOp8Re3dQY+AMKFc4yVofCeWPd4SFFQWBnCYAYu+cQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798652306;
	bh=4Cu5E/mH5oXe2Bq1nXfkzggEIvs8OCdn6vCzLQvk7AA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=B2PejjlzjRVi/YbfMsMtpAadxMO7Nr+s+yK14CaTnw1ttVN1UCX42y9HgRRj7LwSx
	 /ele8yargHAfrqWqBsHHcjmEGct0ChCEW98M3+9m3XklrFVvFIoMXB0x/2jZBPYeSf
	 XjY3XBg8El4mLDazruuhPtZEuGJechVhbzG7ASiftwKITyyDWEgYPe4QQ7o/fHtXgL
	 zxXEDrQaEJ/FTpyQq+c8oVS90vlwwJv82gz1PST4HZW6Ewtq5CbaVy5PShCutaY+Wn
	 b7LpsErj86sigCrtIK/xgCNdF8x/MIWN/hb2rlVsdONlxFnc7iJ/fWwq9d/BsZyCQk
	 WoPZv5euK4lNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6604F40292;
	Wed, 30 Dec 2026 17:38:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B91DE33E
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:38:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AAE5B60680
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:38:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JaYs8JTohZep for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 17:38:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 372E76067D
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2a00:f820:417:0:178:251:229:89"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:f820:417:0:178:251:229:89; helo=mx.nabladev.com;
 envelope-from=marex@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=eGaSIKCE
Received: from mx.nabladev.com (mx.nabladev.com
 [IPv6:2a00:f820:417:0:178:251:229:89])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 372E76067D
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 17:38:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 49CEA103792; Wed, 30 Dec 2026 18:38:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1798652296;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding; bh=4Cu5E/mH5oXe2Bq1nXfkzggEIvs8OCdn6vCzLQvk7AA=;
 b=eGaSIKCEZlliv4yuzEJJN2VuTlZcPE7UmxsvSTWTTsAyN0CbroKzN9tc1x5/wwn1yEKsQL
 uYzCj+ieTAQ36eish3vCkFqhWDgaa7bNT/gYVrAOnIwV4Ef3uVk7MU2m30IJiszTr8cjsp
 UL8alsJzn7VGIrw8ABdJNsYp3lMtkiT6Gly3q7EdDP06pXYw0vodBc/w5OhEEguiSNQU4T
 DoMUFD4g6367CXPwF/AhF7njVt7y/cTS7alElH82OJdwQYGcj/k/FY2fwC7ZVUunlwRZ2/
 XV9t6cfCnSndGrxnfXO6OO7NiN5ESP1sj1hSj9yzDu3vGJiIEC9RR5xfMwzYyg==
From: Marek Vasut <marex@nabladev.com>
To: u-boot@lists.u-boot-project.org
Cc: Marek Vasut <marex@nabladev.com>, Jaehoon Chung <jh80.chung@samsung.com>,
 Peng Fan <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>
Subject: [PATCH] cmd: mmc: Consider only ENH GP partitions in mmc hwpartition
 user enh start -
Date: Wed, 30 Dec 2026 18:37:41 +0100
Message-ID: <20261230173811.297996-1-marex@nabladev.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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

The JEDEC Standard No. 84-B51, section 7.4.86 MAX_ENH_SIZE_MULT [159:157],
states that: sum(i=1..4)(Enhanced general partition Size(i)) + Enhanced user
data area ≤ Max Enhanced Area . If the sum gets turned around, then the size
of Enhanced user data area must be calculated from Max Enhanced Area and
with only Enhanced general partition Size(i) for i in 1..4 subtracted from
it. Therefore, only consider ENH GP partitions in the "user enh 0 -"
calculation.

Fixes: 1d4b3b2fcb85 ("cmd: mmc: Consider GP partitions in mmc hwpartition user enh start -")
Signed-off-by: Marek Vasut <marex@nabladev.com>
---
Cc: Jaehoon Chung <jh80.chung@samsung.com>
Cc: Peng Fan <peng.fan@nxp.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
---
NOTE: I would really appreciate it if someone gave this patch a closer look. Thank you.
---
 cmd/mmc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/cmd/mmc.c b/cmd/mmc.c
index 54c799891e1..3a66fba6dbf 100644
--- a/cmd/mmc.c
+++ b/cmd/mmc.c
@@ -659,10 +659,10 @@ static void parse_hwpart_user_enh_size(struct mmc *mmc,
 			 * GP partitions, subtract their size from maximum
 			 * USER partition size.
 			 */
-			if (mmc->capacity_gp[i]) {
+			if (mmc->capacity_gp[i] && (mmc->part_attr & EXT_CSD_ENH_GP(i))) {
 				/* The capacity_gp is in 1B units */
 				pconf->user.enh_size -= mmc->capacity_gp[i] >> 9;
-			} else if (pconf->gp_part[i].size) {
+			} else if (pconf->gp_part[i].size && pconf->gp_part[i].enhanced) {
 				/* The gp_part[].size is in 512B units */
 				pconf->user.enh_size -= pconf->gp_part[i].size;
 			}
-- 
2.53.0

