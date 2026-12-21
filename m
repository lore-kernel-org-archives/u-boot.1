Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C707606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NPLcL5J0;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=TVfKLdTQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BDEC80D93;
	Mon, 21 Dec 2026 02:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZPRli6O5xqYa; Mon, 21 Dec 2026 02:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6D65F80D89
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821676;
	b=XrjHxT9MtKI3OcBewqK189KsBsIghvFWEwi0aIuRW1NJF4Sf5le7tvBOilR+LuzLlYp4
	 c5ogrpRo6Tla7ljKh5pvf5ii4b2LhqNb6+uGsU2weBMr0XVv+DcoSuo1Xe1v+weoVI7GE
	 fPHNcVUnfvsZMH5Ns9Qq5OfD58rn9Ewd7YskjBC1UG4p+1+gO02fxOZK7lYkUYbVlNDLH
	 u8AZE92NbRow6HVHg7cKnCtm9DghVmJYIhx0zni8KfuTYCbgdvfBNmPn5RCsySUmMGJyN
	 bWX/D3FSKbg2U8sTyp86Jlqam8H/AZhmlAEAGvUHxOwZ6/rG108tGl3acimYtD3bx/Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821676;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jlnTEMw2v/xmmG3YGTr2Hv7l7jRQt3BNemhce+FJQ8o=;
	b=qKbAQnbNf7hLrGyftAKhRzSjkHtXRW3Mpr/J4hCzoDWA1QqJbTorta5LEbMHNyPG/OGx
	 g4V4NSS248vJ7HQx6d3bTwy9hDgV9KwrlwaRzhqgV0CaA5psP6lxJ/vwswyC1zkeEdOVR
	 WkImOuXP+jthpEn6ZhPXX5Sdl5Y/9ta6Tgfhd7DHB4j3XvxJlt+nMZB9VIHo74T+ebMY2
	 wQLxcVV2CNjtGehVN08WmpuRFUhqf6tQd0EsGMBauas5lOR+CDgmUHoflbB5fzlDdAEhu
	 MJyTCYef/16QK0xaR04s9xVGKJfjSOtWMpZ4sW2Dj3a0Bhm/2DtRgxSs05GI4BI73wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=TVfKLdTQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821676;
	bh=jlnTEMw2v/xmmG3YGTr2Hv7l7jRQt3BNemhce+FJQ8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NPLcL5J0sCIjudTqwf6ffR1pjEKPuakvnVPzcidmVEVqaOudL0C75r/C3Gnm8mrzp
	 6aSj1UGf3ze4xwDMch33o7sG2UACvmxhF9U5q+8mBCScOyD6FrCw/oNsrKWmGrsH6/
	 LEYAsP7FALMrh5ajwWtc9eN+XGcEkwOj1CXxufpIDSCyg4QqEsHsP/cTMhaGZCFoht
	 /ryZWmmh/oLdSpC2KgK5Q28x9CLaGGLx+Y8VMJarrnmTn2p3ZoZosDYaBLD5kHy/wO
	 pF7jMeWr6lKkNXw0OWD1Sc3HY67o8BGxI62jCIyvTCEFFA785ZRsgGRAKbjT92rcz7
	 eK8A+zG07H6VQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D65F80D89;
	Mon, 21 Dec 2026 02:54:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E0385DA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D254E80D5E
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ICTZTiNTePOU for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DBC680C67
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=TVfKLdTQ
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1DBC680C67
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:44 +0000 (UTC)
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 872893F6EE
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821022;
 bh=jlnTEMw2v/xmmG3YGTr2Hv7l7jRQt3BNemhce+FJQ8o=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=TVfKLdTQGysTmP5FH5mi2Y6fjO8pztUpgYb/TbRu6m6zT+VmbwSbJV0a6+KJ3x16o
 zzDPEvRHF7MhzaHDfzedaIBiSqG1krmQfSkVej7qSJ3ioJ0Lrc8N1y8AFy+3CNiWIA
 pWRa/e5qlxaofDe/RC9UOR2C+NjqTThM8QH/eMcdEOkySlcB+HvCIDWvNpxszAMPev
 LYzcMWilRz7N7aQj5ZMAiqymug/I+p9+nhFuxc4xmRAhEuJtL+MiA2YoPXZcPXCf2a
 XZqqC1LdHcYQMg1vWuAFteoqTfp5jCZHmBLHqB8MGvKBDsZ8kINpINel7CwIQGdE5d
 8i1EMf7jDQZludTdW/sN1tbl2lllrtkFXANM89yd9IOhHUoZzaul99Olf7Y8QQGN72
 3KeVDaVNSHzAeFdAID/mNZIFynGPQd5K5/4ZX8ysCvLgkzeDH0wynv5FCy7gcMep2i
 lU9jb7v7btpRu4JDlN9nibzz36yVkGq341udAgEN56ZouBxCrJJD+KZfuSd607LpIm
 n/74ANZN5In2e4Vxx1+CgcL+ka3nqaAbfHWP9EFLTEq5TJndTG4bZe0NurqEkTyqP1
 hYHj0yzRZzrW6ZJKq/QlRzndrgaMHTu8j203ysicwk1Gk6WitQ57WuP8qJKEu9Fj4Q
 i8Wg86USUvn50UTXuyTy3Wkg=
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b933ce3f96so3077972a91.0
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:43:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821021; x=1798425821;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jlnTEMw2v/xmmG3YGTr2Hv7l7jRQt3BNemhce+FJQ8o=;
 b=pEkWHDSyHbHJ9iYm4Crl0wsbCxUU1067Fpop4Jfx/xjQ1NNyc0GYgm1jQgVLpBkGW9
 wNLmiGIqG1NAAIqr9wcPFbCBHPTqtDMOl0+uEvvKtYEhrf94GQgT4YYKOMeOdkptgAZn
 h7oEssvnrwtEsdAlEIJuCHBROXRloIii3AgAnORNWJD3W6BY0opuhPB5WbN4OnedT8lp
 W0ZLYqVr14FkLhVa/4MsMMApngEpI9boZ+PJ40PoohA91lmQLIrD61vrDHwqvS3KXbLC
 AtnhYXfOf0iATcTtl19eRlx9VXtvW7jQEmS6PkjbZivoLLnrTDXqnIX6tz2FXy1EACcE
 i0WQ==
X-Gm-Message-State: AB4q+uH9xukUapYFktO6le+7WyGbpyX1EBLRdI3KbgtawYgWEKJ83B6a
 tBKbzsZGWbve7bKzsx7W8f9CBQezf73j0EjgO4pyhYIr6u7rrnc869LBgSZggJjCCqTb/g2sHKW
 xwNVvqD+vlNfsugILrUW9eXUebPqSTwAu8T/fAFwaID2oxDGrcSyVYK0fgEthTrYTIzstDerUST
 VpoYry2FPe3B/IuTqLMA==
X-Gm-Gg: AZFdTZcOMFEPRyAAljMeLLctHL+ujjkMg7f8DYhzt1AVnWN7rpb/Wmfa7hwAODoBudq
 Wo4vWDcKw85KAHZY3EasBfdBfyJQs+pEMrDDiWsDLOPqFIImVhbYKU6X4sxtga3FvLJBO3cLk1E
 gXfyCRhrnodcyFih6jQuemzmah4h2rKpefAZ/95wC8drveELH3fLJ52n9nBT9QIkofXuQfr8KGN
 m+1BA3pQgPaw/flBvG8m6ySYxHog0ECbXRw6Unsi+9Y+Y+B+G9VbRcb/ZpB8Arz7f0jTkozvMtz
 IYh9bqOGKc4j2gbXtczwUacyCc8/jI5kOe+b2RVvvcrpO0EfeUe9MX3pXSm/BqImIDfv4dlGbzE
 K13kk4KuuNd7hHml8g0VM5FEt9W55JOQmbgTlgFkEmJ5gUJ661kGO6iO2fzTaJ8hu8LQV5di3om
 maysothyURqjdLdDznYlTnxwVFjPhAWXk4bGdInSTT5EoydnE1IrA5Mggw9n5ne3KlsPgMe60=
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id
 98e67ed59e1d1-3b9b3a8baa8mr3661030a91.20.1797821020919; 
 Sun, 20 Dec 2026 18:43:40 -0800 (PST)
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id
 98e67ed59e1d1-3b9b3a8baa8mr3661023a91.20.1797821020550; 
 Sun, 20 Dec 2026 18:43:40 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm3594912a91.1.2026.12.20.18.43.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:43:40 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>,
 Aristo Chen <aristo.chen@canonical.com>,
 =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Danis?= <frederic.danis@collabora.com>
Subject: [PATCH v2 1/4] cmd: pstore: name the saved dump records after their
 zone
Date: Mon, 21 Dec 2026 02:39:32 +0000
Message-ID: <20261221024043.75144-2-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221024043.75144-1-aristo.chen@canonical.com>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261221024043.75144-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux names the file of a dump record after the zone that holds it:
the record of dump zone 2 is dmesg-ramoops-2 in /sys/fs/pstore, even
when zone 0 or 1 holds no record, for example after its file was
deleted there. pstore display dump <n> also shows the record of zone n.

pstore save numbers the records that it saves instead, so a record
that follows a zone without a record gets another name than in Linux,
and another number than the one that pstore display dump takes. The
help text says that the names are like in /sys/fs/pstore.

Use the zone number in the name of the file.

The zone layout test saves a record from dump zone 1, so it now looks
for dmesg-ramoops-1.

Fixes: 9744d1a54784 ("cmd: Add command to display or save Linux PStore dumps")
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2: no change

 cmd/pstore.c                 | 6 ++----
 test/py/tests/test_pstore.py | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/cmd/pstore.c b/cmd/pstore.c
index 51d9ed93c38..7468e8824e2 100644
--- a/cmd/pstore.c
+++ b/cmd/pstore.c
@@ -491,11 +491,10 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 	save_argv[4] = path;
 	save_argv[5] = length;
 
-	/* Save all Dump records */
+	/* Save all Dump records, named after their zone as in Linux */
 	ptr = zones.dump.addr;
 	ptr_end = zones.dump_end;
-	index = 0;
-	while (ptr < ptr_end) {
+	for (index = 0; ptr < ptr_end; index++) {
 		size = pstore_get_buffer(PERSISTENT_RAM_SIG, ptr,
 					 zones.dump.size, buffer);
 		ptr += zones.dump.size;
@@ -514,7 +513,6 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 		snprintf(path, sizeof(path), "%s/dmesg-ramoops-%u%s", argv[3],
 			 index, compressed ? ".enc.z" : "");
 		do_save(cmdtp, flag, 6, save_argv, FS_TYPE_ANY);
-		index++;
 	}
 
 	sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(buffer));
diff --git a/test/py/tests/test_pstore.py b/test/py/tests/test_pstore.py
index 1105a96220d..8473b7ff625 100644
--- a/test/py/tests/test_pstore.py
+++ b/test/py/tests/test_pstore.py
@@ -235,7 +235,7 @@ def test_pstore_zone_layout(ubman):
 
         with tempfile.TemporaryDirectory() as outdir:
             ubman.run_command('pstore save hostfs - %s' % (outdir))
-            with open('%s/dmesg-ramoops-0' % (outdir), 'rb') as f:
+            with open('%s/dmesg-ramoops-1' % (outdir), 'rb') as f:
                 assert(f.read() == dump)
             with open('%s/console-ramoops-0' % (outdir), 'rb') as f:
                 assert(f.read() == text)
-- 
2.43.0

