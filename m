Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCC1606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 05:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BqfvjA3q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=H8afNEon
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51D3C40AF5;
	Mon, 14 Dec 2026 05:01:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pePVReL5l7-i; Mon, 14 Dec 2026 05:01:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3D5A040ACF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797224478;
	b=WLLyk/nRvqa+f+Bq925fe6CTVLwZvKuPglRWHHD9o5H4FrJ1RbR66j8yCtYQ2mt56GZc
	 jtDBI6l5fQSx7HqKE7hAy4BkEZ0M2bt5mHxG9A6WBhfrGJbV+3RNqcoIhgc5tXwoX8ejX
	 deg6ofBKd3BYY2/x2tu3zlpJ09lp8WBcqvX8RdDvpbgLcAhY6JBupUjWkqI0EdDsr0reD
	 9cmGDE3AbtwAxM4XiipZSSjXLzf26trHYS7zRJ1tM9XpSGMzlIXfvMTbaihk2zGCivn8v
	 Yl7DUhY9Fr2VmwbAhdJU53G9+sDUcJkBwZp8zOzsOBYI1raSavJbh3AotX+IWSs0c2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797224478;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:
	 X-Migadu-Flow:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ob4rPHCeKnf450JR8buTBRpdwaCH0v/AWGzS1UTHcs0=;
	b=VPXRk6f4JNyk20JJn6ZWDNCrJBHQuDKoHoKYZP1sh00z6FEzlZ5SaYwMvjw8D+mDv/cS
	 9V4erK+Qc8DYi1PnYXTjS9BvddMGMS2yFsEbAN6j2sNIc0rY4svZHyns1pvc0lpvxQE9r
	 WJT/wdmD6r/nHR4kcBaMGBZCfTxFj6+KSbbWvpZbAfmUwtZsNjrRU7TmCHb30dM1W1oCQ
	 H03lvOtm/NqnNk5K6AbFVXYkQTof8w1ui8ccW7zzfIYSi/rfiaojye/wysaN/qVgveWQK
	 UqtO7FLViCjacDEvx7A9//iM6gWTIwHO9N4Sq9kLOzDdrEVWVgTBbY/AKZg4aRtRofw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797224478;
	bh=ob4rPHCeKnf450JR8buTBRpdwaCH0v/AWGzS1UTHcs0=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BqfvjA3qXa/YRJLwbN2Ox7baZco5XG/xfoUJ8GGrYQUabfCnkCBcrsxjYmXrAVtN8
	 qt7yy1U+u5RDcdzvUiUdtVyzzOZ3hpIiPRVqO8kmN/2E6yI97N1Rp3MJ3YKbT8Cwoo
	 VQ+aJmwdxh2mLls5feKxpY+sqmz9DinjEm2mzh3Mm6SqaULCfSJ2uXAUyqR5JE6STg
	 l7k3sHS6uDRmWwiDk7SaEcyE/MBJ/PhZS5xWnrAyNqNLS3YvJ5RzapVVl10nOKqarr
	 F2R+CaDVGDJmanBkvHYrbegAsgX/UXTiOJxmNhKFh4AWBOr1K4FOuCfddopLDoouvH
	 bkq8grbGut9Uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D5A040ACF;
	Mon, 14 Dec 2026 05:01:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E9914372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:37:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB1954008D
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:37:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1tFsTZb5gYhM for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 02:37:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 01AFA40087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::24"
X-Greylist: delayed 302 seconds by postgrey-1.37 at util1.osuosl.org;
 Mon, 14 Dec 2026 02:37:40 UTC
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=H8afNEon
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::24; helo=mta0.migadu.com;
 envelope-from=guodong.xu@linux.dev; receiver=<UNKNOWN> 
Received: from mta0.migadu.com (out-36.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::24])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 01AFA40087
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 02:37:40 +0000 (UTC)
X-Envelope-To: u-boot@lists.u-boot-project.org
DKIM-Signature: a=rsa-sha256; bh=T2q61mJn+dbJwifgow0w0U+KBmWQv8bcRdKEgHtB/mQ=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797215858; v=1; x=1797820658;
 b=H8afNEonsq3doYR9puHc9S0GSu550zJ6tIoWjlchRzB0e8HdjzIWCnLx4ot47ysamZpd+8hY
 R1pzBdSx1vQEP2SxBjUTRwE+f7iZ528g7+LNYb15aX2Z84IYEYusQ5mnIx+gRnap1bdBD/XeMz7
 hNrxRMlkZW9q3JtKITMiZntA=
X-Envelope-To: u-boot@lists.u-boot-project.org
Received: by mta12.migadu.com with ESMTPS id 0b1f207f81d64cc3;
 Mon, 14 Dec 2026 02:31:31 +0000
X-Mizu-Trace-ID: 0b1f207f81d64cc3
X-Migadu-Flow: FLOW_OUT
From: Guodong Xu <guodong.xu@linux.dev>
Date: Sun, 13 Dec 2026 21:31:25 -0500
Subject: [PATCH] .mailmap: Add entry for Guodong Xu
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-mailmap-guodong-xu-v1-1-6b8466c89dce@linux.dev>
X-B4-Tracking: v=1; b=H4sIAPxUH2sC/yXMQQqDMBBA0avIrB0wI0jrVcRFqpN0iiaSmCIE7
 25sl2/xf4bIQThCX2UI/JUo3hWouoLprZ1llLkYqKFOkWpx1bKsekOb/OydxSOhebAmUk9uTAc
 l3AIbOX7TYfw7pteHp/0+wXle3Bx7wHYAAAA=
X-Change-ID: 20261213-mailmap-guodong-xu-f8ea2219e0f6
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Marek Vasut <marex@nabladev.com>, Yixun Lan <dlan@kernel.org>, 
 Guodong Xu <guodong.xu@linux.dev>
X-Mailer: b4 0.15.1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1227; i=guodong.xu@linux.dev; 
 h=from:subject:message-id;
 bh=T2q61mJn+dbJwifgow0w0U+KBmWQv8bcRdKEgHtB/mQ=; 
 b=owGbwMvMwCXWtEl1Z3CGpCDjabUkhmz5kP8fDOuPnLhwKucVy974KIXJLzfdq+8X/X8xt6rkQ
 VzzziVxHaUsDGJcDLJiiiyHj7Zkb33lE+37nPMHzBxWJpAhDFycAjCRTUoM/8PvbT4TfXu6XOdE
 1kvTHrp/fDk59OonQb58aeVMJxnlE36MDAfurG4x6znLtEcsJlzxZ9KvK93tGpctr639eC4ovUh
 4GysA
X-Developer-Key: i=guodong.xu@linux.dev; a=openpgp;
 fpr=90B1DC3DF0BD10FD1227BD6344F254AF42F143EE
X-Mailman-Approved-At: Mon, 14 Dec 2026 05:01:16 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use my linux.dev address for U-Boot correspondence, including for
contributions made with my RISCstar address, which no longer receives
mail. It is not tied to a personal or employer mailbox.

Signed-off-by: Guodong Xu <guodong.xu@linux.dev>
---
The Linux kernel's .mailmap carries the same mapping since commit
b2ddfc1c1afd ("mailmap: update entry for Guodong Xu").
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 69864244d02..cb048d92402 100644
--- a/.mailmap
+++ b/.mailmap
@@ -57,6 +57,7 @@ Fabio Estevam <fabio.estevam@nxp.com>
 Ferass El Hafidi <funderscore@nura.eco> <funderscore@postmarketos.org>
 Greg Malysa <malysagreg@gmail.com> <greg.malysa@timesys.com>
 Gregory CLEMENT <gregory.clement@bootlin.com> <gregory.clement@free-electrons.com>
+Guodong Xu <guodong.xu@linux.dev> <guodong@riscstar.com>
 Harini Katakam <harini.katakam@amd.com> <harini.katakam@xilinx.com>
 Harsha <harsha.harsha@amd.com> <harsha.harsha@xilinx.com>
 Heiko Schocher <hs@nabladev.com> <[hs@denx.de]>

---
base-commit: 496cb67596cf83a0c75a9ccf138c6fb4069c730f
change-id: 20261213-mailmap-guodong-xu-f8ea2219e0f6

Best regards,
--  
Guodong Xu <guodong.xu@linux.dev>

