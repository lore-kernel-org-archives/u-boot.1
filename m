Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC92606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 21:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ftTttT5i;
	dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org header.a=rsa-sha256 header.s=20240131 header.b=J9i+sKvT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0F98E80E5B;
	Sun, 13 Dec 2026 21:57:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahzlhNiPrB2C; Sun, 13 Dec 2026 21:57:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 238D480E2F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199077;
	b=dBQA666i+gi0NFD9YoYuEou/1QFdribxfp4gWjCssKqe1FTvKAmPmjm+v1/vQwO1bwUF
	 VZZQH8ZfoAEDo2ZWukmmgYSe41ZhxisU86XDIBSfzAFpXTUPlj+XCwWE+CHeFLWQDrAo3
	 oCBEH6YoiSWEZBVWOWeNWjvGajsklvVBEUv8qtykrfnV9DsSmBidMIMe3YOjJhvgx2o08
	 DUx3lDKLoTcZwdZNkhmYfa13IlX98olWVx9nn4XB5BIvcz62MsBqhteOpW50rgahAuGHX
	 h04i4lXO1RL4wdVYQRiHynykujk6VKdkznd9Abrtpwj/jT54kG37n/0sgkToG01aYcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:From:
	 DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zE5HIrwQ8T4obqAEF9VI+kByyxpsfsAdlVtTrLwn2Uo=;
	b=DnF37GwSEm6v4Zqp6C8QUTFWhHlsVHxQucvU7HzHIBWy4pGUsikwvfSju89KGkk3w6R6
	 HfdtOVWyz7sJiFwWhZNdZO9JMkleaN9eQtw+t48fQS4c91HuPSBbt++qMKXjfZhkcjsuu
	 mmljibt41/WTf0RTM4ExX+kMTy8lmhPbNqLkqXcUZHgR/imqe+L3eZoKI2QVDp4Y5H4nI
	 txbz+VOC5n117CxiSS8nLPUWDXl0c1/ldsxSNQ3yxhTjwKlDmE+YSfbEK2Q7aNZRfs2XH
	 fLoQasDD/68puEFQCiq4jutm0d8imH0Yqwk4ZfV2oh2kUNNzBXnTnhDPXFT1NUiW0eA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797199077;
	bh=zE5HIrwQ8T4obqAEF9VI+kByyxpsfsAdlVtTrLwn2Uo=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ftTttT5ijVsHHfqvr8jPxSUfGh4V9UeAZHi3k1m7uaUMZUj4ozVCVVaDSfPwHVZdt
	 Q+SijIgTCRx8bdtYftBYnJ4KVbehiGOING693iOLnIpElm3QwXdMhrUldu+YcUkfXN
	 Ef4IHaB60oFQkmcXWavuRxKc7aEgnAMgFs37FaxKdPvR831a30t3sQbZWB3uO49WaI
	 PbaI6QiE/YMHX5G3IPJYoPbU5ubQEAnotM1VmAY2nbGMzyQ2yckts1t61JjMIYF851
	 C4wWnQQL0Y2ATpIY5q2l8PKF2iQAPi9qcJMZnMlt8rHV7G0vd/VYq2qLKqzwwnMaYL
	 FJv+GRgaqOH2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 238D480E2F;
	Sun, 13 Dec 2026 21:57:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B6D03F3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A8BFD60645
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lcNLfCZXtXco for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 21:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D0D8860683
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:470:a085:999::25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:470:a085:999::25; helo=mail.netbsd.org;
 envelope-from=berte@netbsd.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=netbsd.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=netbsd.org header.i=@netbsd.org
 header.a=rsa-sha256 header.s=20240131 header.b=J9i+sKvT
Received: from mail.netbsd.org (mail.NetBSD.org [IPv6:2001:470:a085:999::25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D0D8860683
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 21:35:16 +0000 (UTC)
From: Behzat Erte <berte@netbsd.org>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netbsd.org;
 s=20240131; t=1797197200;
 bh=zE5HIrwQ8T4obqAEF9VI+kByyxpsfsAdlVtTrLwn2Uo=;
 h=From:Date:Subject:To:Cc;
 b=J9i+sKvTczWnAH6q+o5TdEgH91lnYDYCBUe7A9A+Wf7VczHB5NQP5w5NqBSQyvT9X
 e3hvtC+P1due0A1iTRpfOA2LqIVZJc/XP5c73/r86kMqJbjB6ojH7hIAGwr96Z6c6Z
 4fqA8tdITy2zOvtmHJ1CSAY/K9/lFDxinEr0K22A=
Date: Sun, 13 Dec 2026 22:23:16 +0100
Subject: [PATCH] fs: Keep 64-bit file positions and sizes on 32-bit targets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-fs-wide-offsets-v1-1-fbdfb5fc5691@netbsd.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSwrDMAwFrxK0riC2gwu9SunCsuVGXTjFSj8Qc
 vfa6XIeb2YD5SqscBk2qPwWlaU0MKcB4hzKnVFSY7Cj9cYah1nxI4lxyVl5VXSOQ6TRn1MiaNa
 zcpbvUbze/qwvenBce6Y/KCgj1VDi3KcW9BPs+w9IfUYLiwAAAA==
X-Change-ID: 20261213-fs-wide-offsets-33eacb067ddb
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Sun, 13 Dec 2026 21:57:51 +0000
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

The load and save commands parse the file position as an unsigned
long. On ARMv7, a write at 0x1002030fa0 ends up at 0x02030fa0.
The size command also loses the high bits when setting filesize.

Use hextoull() for the position and format the full size before
passing it to env_set(). Keep addresses and transfer lengths at
their existing widths.

Signed-off-by: Behzat Erte <berte@netbsd.org>
---
I ran into this on an Orange Pi Zero while testing sparse FFS files.
With the fix, reading back at the requested offset returns the written
data and reading at the low 32 bits returns zeroes. The size command
reports 1002032068 in hex for the FFSv2 test file.
---
 fs/fs.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/fs.c b/fs/fs.c
index b18ccec8cb4..dc321d06ffb 100644
--- a/fs/fs.c
+++ b/fs/fs.c
@@ -842,6 +842,7 @@ int fs_rename(const char *old_path, const char *new_path)
 int do_size(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[],
 	    int fstype)
 {
+	char value[17];
 	loff_t size;
 
 	if (argc != 4)
@@ -853,9 +854,8 @@ int do_size(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[],
 	if (fs_size(argv[3], &size) < 0)
 		return CMD_RET_FAILURE;
 
-	env_set_hex("filesize", size);
-
-	return 0;
+	snprintf(value, sizeof(value), "%llx", (unsigned long long)size);
+	return env_set("filesize", value) ? CMD_RET_FAILURE : CMD_RET_SUCCESS;
 }
 
 int do_load(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[],
@@ -906,7 +906,7 @@ int do_load(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[],
 	else
 		bytes = 0;
 	if (argc >= 7)
-		pos = hextoul(argv[6], NULL);
+		pos = hextoull(argv[6], NULL);
 	else
 		pos = 0;
 
@@ -983,7 +983,7 @@ int do_save(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[],
 	filename = argv[4];
 	bytes = hextoul(argv[5], NULL);
 	if (argc >= 7)
-		pos = hextoul(argv[6], NULL);
+		pos = hextoull(argv[6], NULL);
 	else
 		pos = 0;
 

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261213-fs-wide-offsets-33eacb067ddb

Best regards,
--  
Behzat Erte <berte@netbsd.org>

