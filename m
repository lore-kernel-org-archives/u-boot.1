Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C3B606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 13:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jYE6Yn/N;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhLPpOnC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 22CA060755;
	Mon,  7 Dec 2026 13:15:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5zb2dCkAy8RN; Mon,  7 Dec 2026 13:15:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FCB960725
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796649323;
	b=aIILVCNDNoqOav+Hm7dEP3TQvVxihJgzNG8CPJ2vwUUYSpx+6/h1kVBdOlv71BsueDHZ
	 J486pz2aom7QyNeLRe7+w/HDyDsdPM0qJ037t4U7+6Qxo8QhYbQb5u+My3UGy0MpufypW
	 n8YYttRKFrb1tux02RTPAx2NjwKxmE7odNZWAK4KDUp7T5hb0VVGJiPfSyGwUVsFA23MB
	 riCYjZPdnXfYr20h6l6dehmfWbA6MbMYinuANS1VXNDm+gdVkFbXzF3kRJT7OFXzwvy2f
	 M2FHlMzNnYOKSiWKOA1H/PD3p/lLVyeAeoq7qnbZVdh70agef23IhPPhNnl1aZLqmgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796649323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2hIu1lLBVgQUXhAOhudokQEu+eyXcOW2qezFIJWv400=;
	b=DHEAnXOjEcAU1ZbQAQP8mElhnpUSQBFdcNCj/gn8w8/SUm5OHCzmAJptqalpKBlVBYge
	 Yg0Hp9aMkwq04pD5WWULZWub9x6HSivm6F4vhDP91yjeb/XLoAeHw9ehkNdD7F9xk0w5F
	 8io4SlmoftemVJMjwuAVeB+JhrVQC+BJ3wZMtp29u6J1FWayQgmK7TI1RS9+cN4m2Jisc
	 D8RNUzyjorr/lCg3c0b6dY35I5itSlS3jeNF9XXtqiPHSzhgeptnJAyVlPE0sguvTish3
	 UgA/+Ovack787/UpmgQcIU2c44qBcGHj8Vne7NFOFb0amwI1ssETuWviKsJ5erYaLSg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dhLPpOnC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796649323;
	bh=2hIu1lLBVgQUXhAOhudokQEu+eyXcOW2qezFIJWv400=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jYE6Yn/Nk9FUNpJCLSO2qZ6ZseTT7G8crmMGcW7Xoqxbx4O2SMxZCnJogVi9Mocbz
	 wAU3B0GMex37UfbTjKvBpGSRQ5Cq4ycR9VjV7Cb3gFIb7iCRKeMBTHV8EFFyK7pwcQ
	 Z/d9ZuGXeItKdhIRHqWKRn2eme/ddoG62MK7IOmzzuMudYSlMm+l0CoU6xvy+G+R+9
	 LCJciSXErPaImdkcs0lSeF3nBJvFVXI007VLEzBIsdi7kFQ6LrTb7NvC3q/pJaqXZ6
	 VbweZKfpA4BsxNxE/iBL5JOTdhx9/56eWKP/mGeTIW2ts6EMKEFtVdhnVPmCmWO8o5
	 lWZWJ/cMLhvjw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FCB960725;
	Mon,  7 Dec 2026 13:15:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3ED87B6C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:34:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 30634606AE
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:34:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAcz7GsLjb1Q for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 05:34:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 800986061A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::b132"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b132; helo=mail-yx1-xb132.google.com;
 envelope-from=dilipchowdary21@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dhLPpOnC
Received: from mail-yx1-xb132.google.com (mail-yx1-xb132.google.com
 [IPv6:2607:f8b0:4864:20::b132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 800986061A
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 05:34:06 +0000 (UTC)
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67da3d03263so2600860d50.1
 for <u-boot@lists.u-boot-project.org>; Sun, 06 Dec 2026 21:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796621645; x=1797226445;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2hIu1lLBVgQUXhAOhudokQEu+eyXcOW2qezFIJWv400=;
 b=dhLPpOnCnQ3iLCQ5VFDUzA8L+Gx7RAH5S2ZI8rNaJx+Oa0o2H5MLcpH9hLSJkgPgc0
 XoN9oAuGW0D8znkRHf9HXnAjS3G//VSghGb8+jAi18EwTIViQwKiQFRkIwkKMcU+MlDK
 3+l5AYY57t+0bmBLBPicJasN7CekQlmFE06siEclVMrfTVRf87O7mTveoLW8RVqMpNGT
 75elkirHX0njfZX/1ejqBgytPRrUW2rzDlCNBdEcKPWXxtwKyOUlyid7RZ3Tqf9TdG5h
 ugo0qQ5k/sIuFb9BdQ+ZNXPLHu5MYG88QAkDY7PbIncrjsKm2gFJVonDb2dVuwCl3Tb0
 J0bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796621645; x=1797226445;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2hIu1lLBVgQUXhAOhudokQEu+eyXcOW2qezFIJWv400=;
 b=1/Vpf2NNaSwAM3QOLDZko0y+TRNkQ37d0xKdK0n4YvUOfwr4zGFfI4Q+Zfzjn5LB/+
 eyJ2bDNDxVjyz9Yc0clzOvSzbUQvxpZv+Btya7cg5eleqBwwtgbgzzJOAqqH9C5JcAop
 vbVrL2L0a8jW3nsQBako17MATwUSXDNiLhrZfqembun3+++VKasPsykKTV/RpsAMxApI
 VR1Y8aUC60zSHssXsaA9ueHNmFGjB3/sDEJgohZiDcV7Mml8mNI+Vzfr2xdxlxY9vKpb
 /ZkMJXOzkdeZOEZjlwWSEeEKotMTgtBFdMo/l8guhCeyxsn2Uni8rwiCrmf43xOQjSSG
 cJyQ==
X-Gm-Message-State: AB4q+uH0yW32u4NRU0ASDL3whJT6FLNG6tsyYKk834PzM7eddf1cZqD1
 S3xidrkRpG932daaUx1/W7nXSyUkW20nlDCHoTUJ1qF8qoT+4XGB8IbDGN0stFeh
X-Gm-Gg: AZFdTZeqRI9JVVAa4g0LnTHjy3bRBHc5MP2m2G2pqMEFqlTANbCrmdWrLvOxA/jdJ1R
 3VZSHaBPPg4e3G9eS2ZDPmpWo2G5ew8lW5figDI2QRFTA/t/KERfs5+FBxj7fM6CKjejpSjKG28
 S13mMxSXE4vlVjAYE31wsMWFBoe/TkMZ0fPujKcTlLqH+lGqcbpU4MrpDkRoWSGBqqdMRWDBu94
 20QvClN9qAWXymuSxR4siiD8Sdyz7R0AieN+ZCXXWSCmIbrez6OUidmuHGjMKwiOwXi18HI4WZp
 jH6frPD1LAkjQUeMjPUTfHdacQpi7kEUP5A3fKWZJESeOcD/c0eKrHoQYsgDbcj0fZyRnLvR7ga
 2WjiUtvVp50vqEVlBc2ZIsMJQMMe+/MuaAP9o7Lq1yX/SyHQvE6BVSJKiCUx53HPp/CYhAZq2v9
 x83V/PJ/LOFHCIA2I4/5fwjQjzg0qtn7qYzH58c+HCzudo21HhaQkrTAXGovFlyGxBb4O7DYdAK
 rZMRBvwg4DSE6Ru0XITIKuMxT2buxag5gMtG87gwVCE3qtxJU8KTTSgXKN3qBnFxLIagsrr7XDe
 fSiu+QnbD4JgqrzD6mgUk0btyghSfN1MINVai3a5SjLiWfnns+YC++6BVURF/k1arH7HoeT+9LL
 U++cRGoKgSaYsWee1ubj5xt64LRWXj9h6Fa+GxP+M8f0+cLJE0A==
X-Received: by 2002:a05:690e:1487:b0:67d:c05f:a35c with SMTP id
 956f58d0204a3-67f6ec8a401mr3441506d50.73.1796621644931; 
 Sun, 06 Dec 2026 21:34:04 -0800 (PST)
Received: from d3sec.localdomain ([216.170.66.174])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-67f0cd1ba08sm4008551d50.14.2026.12.06.21.34.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 21:34:04 -0800 (PST)
From: Dilip Mallavarapu <dilipchowdary21@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: joaomarcos.costa@bootlin.com, richard.genoud@bootlin.com,
 thomas.petazzoni@bootlin.com, miquel.raynal@bootlin.com,
 trini@konsulko.com, Dilip Mallavarapu <dilipchowdary21@gmail.com>
Subject: [PATCH v3] fs/squashfs: fix out-of-bounds free() in symlink path
 resolution
Date: Sun,  6 Dec 2026 23:33:32 -0600
Message-ID: <20261207053332.198469-1-dilipchowdary21@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:14:56 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sqfs_clean_base_path() calculates the starting index for freeing
base path tokens. When this index becomes negative, the cleanup
loop can access memory outside the allocated token array.

Handle negative starting indices before entering the cleanup loop.
Normalize a starting index of -1 to zero and reject indices below
-1, releasing the allocated base tokens before returning an error.

This ensures that the cleanup loop operates only on valid token
indices.

Signed-off-by: Dilip Mallavarapu <dilipchowdary21@gmail.com>
---
Changes in v3:
- Preserve valid root-level symlink resolution as suggested by Richard Genoud.
- Reject excessive parent traversal.
- Restrict memory cleanup to valid base path entries.

Testing:
- Normal sandbox build: successful.
- SquashFS regression tests: 3/3 passed.
- ASAN-enabled sandbox build: successful.
- SquashFS regression tests under ASAN: 3/3 passed.
- No AddressSanitizer errors observed in the test logs.
- Checkpatch: 0 errors, 0 warnings.
 fs/squashfs/sqfs.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
index 2092e3c1c71..56f97c1a020 100644
--- a/fs/squashfs/sqfs.c
+++ b/fs/squashfs/sqfs.c
@@ -391,12 +391,21 @@ free_strc:
  */
 static int sqfs_clean_base_path(char **base, int count, int updir)
 {
-	int i;
+	int i, start = count - updir - 1;
 
-	for (i = count - updir - 1; i < count; i++)
+	if (start < -1) {
+		for (i = 0; i < count; i++)
+			free(base[i]);
+		return -1;
+	}
+
+	if (start < 0)
+		start = 0;
+
+	for (i = start; i < count; i++)
 		free(base[i]);
 
-	return count - updir - 1;
+	return start;
 }
 
 /*
-- 
2.53.0

