Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0097D606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 09:58:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0cCXwI5o;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=WUhf71ni
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C7D7980859;
	Wed, 30 Dec 2026 09:58:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VMlAYYrivZQn; Wed, 30 Dec 2026 09:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2B82680881
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798624715;
	b=r8UCux7q7IqinBNDS8oGhIAKZZmV/70hnsBoMlj8yJLEX58JNaaLiU+XqKyjxbLfbAFg
	 IjGidzSpqP+HtdPn1zd3PDimHyA9RzOSQ6IjjTWC3+vFl0fjTth8l5N1wm7BnhhJ3CwYw
	 4H7qdYYDtIGy14UIMokU6Q3WZv72jt2KvnRnlTW6P6TPnm+RGiDq+DJEzzJIgdoXdTvsc
	 zFlSN0whCjj1fhJENJkJngLGaGmNU/F2egn1s9gKNJ8ecG843B4DKmFvDBZ/hB0hSEIwl
	 /3opQEsWkl8CHvLIml4n7yDwccXU1amr+KmHt7oKMDpeYBUNDKQyDTgy4LdoQoOk2gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798624715;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Greylist:Received-SPF:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Report-Abuse:Feedback-ID:X-smtpcorp-track:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J/oz2GFCW+qDpAeoIlShCh614qetIXoUwHzkn50iZGI=;
	b=SZ++SPNT6q+Q8dKjgwf0Qeaa9a/hgJOptt4ZAzbIENpQYaFD9h2j3V01BvV9zXTqxPI0
	 jYxRaZI8NMFl4Lk9t2FRsS6p8QBeAJ8CtcL07DFqFYvMhfqrQ70mel3IkpZrH79l8SKln
	 QlUNvzs/04jPe1/LQUS7SjcRl2TjwNIdZUyj90B1yF1KZtOczoQtNwLBHHCufCswEkrR7
	 afHheXVgcoxZ+CKnSQCuwmb6Urz7I9nKOrcnPzizSx8WQUbECT4Xptp83O7a3XgxfgepN
	 y+jFl8slgo+O7uMmPIJByigfKFUmjYIFR4QXzqeFLhnieOBm7brKM/jnGRuJ2JoWkGQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=vominov.com;
	dkim=pass header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256 header.s=s1447476 header.b=WUhf71ni;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798624715;
	bh=J/oz2GFCW+qDpAeoIlShCh614qetIXoUwHzkn50iZGI=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=0cCXwI5o+lDwjjpUHHxqcCoIXymMgnmLos9PrkUMeywRDP5LYmhfw2/xcnQ5nIC+s
	 gqtL1IDqnVgUrQDjEL8RXEx7Samum9Chx3M/zDHJ4tHWBQfZU9N4xT5ATGB1xcfJ66
	 wcYQKQLcJiTH64C2DjQtUlPlicPoKkRjnf9xBBamvZBB6n5HK5spgJdmim+XfM5kf0
	 8Mf3Ee3hiaxgam4vQ9Bwec84KXnVu0qhsFRyqr8xDJ+U31NbcryUSu1uSL62g3LkiP
	 mcC+reHC9SEuIZrw+VzK7DRO15EJ1YdcPVTbAAqeND0HyMpFpBo+PHcVfbYYXpGx/n
	 mrVvlD/rLLC/g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2B82680881;
	Wed, 30 Dec 2026 09:58:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA15D32
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 09:58:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2C06880843
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 09:58:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eeXFqHbecE8n for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 09:58:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 47AD18082F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.71.151
X-Greylist: delayed 86446 seconds by postgrey-1.37 at util1.osuosl.org;
 Wed, 30 Dec 2026 09:58:33 UTC
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=vominov.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=vominov.com header.i=@vominov.com header.a=rsa-sha256
 header.s=s1447476 header.b=WUhf71ni
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.71.151;
 helo=a5i151.smtp2go.com;
 envelope-from=bounce.9dvgjj8eemh40t1=0lwitl6qrx7w=v0iwbn0tgtet26@em1447476.vominov.com;
 receiver=<UNKNOWN> 
Received: from a5i151.smtp2go.com (a5i151.smtp2go.com [170.10.71.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 47AD18082F
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 09:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vominov.com;
 i=@vominov.com; q=dns/txt; s=s1447476; t=1798538296; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=J/oz2GFCW+qDpAeoIlShCh614qetIXoUwHzkn50iZGI=;
 b=WUhf71niJJ2nHCN/R8GvAOSPGGl6pZFte8z9ei3X66kAEcbYwL9FhM9iDInihY1L6lSHE
 +y8GHlBWF72F60Uspv9mwVncLUZqnzM8ZV28XJdCFhDt5yY6ao9YXnnstU2JNpyBYuhNGJT
 abbUTuAkkZg3myFgMUBAk+LD2vyNiOWV8powKZ2FQafhXgXnrd63W1oDSJ9lmD/1DuGeJNz
 K619JkQL4eFlBsCHTuQuLX4HlgQKiwf373GUqy2POBSgrZqTc8J7Mk0xWjnehaaBSdLTD3m
 7G9bROA1w/dsHYReTgEDUMHshPE8As61jFOT51Mu+3/TmWVEGXCXluHtqf8g==
Received: from [10.145.253.50] (helo=[10.157.238.111])
 by smtpcorp.com with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
 (Exim 4.100.3) (envelope-from <anshul@vominov.com>)
 id 1xiTxa-FnQW0hPqtyq-6CnA; Tue, 29 Dec 2026 09:57:39 +0000
From: Anshul Dalal <anshul@vominov.com>
Date: Tue, 29 Dec 2026 15:27:27 +0530
Subject: [PATCH] spl: spl_ram: avoid repeated calls to spl_boot_device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-minor_fix_spl_boot_device-v1-1-df32813f51a2@vominov.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMUQrCMBAFr1L224BJUaxXEQlN8tQVTUo2FaH07
 q76OTAzCwkqQ+jYLVTxYuGSFeymo3gb8xWGkzK5rdtb5wbz5Fyqv/Dby/TwoZTmk3YRxg6H1CM
 ijGlH2k8Vqv3ep/OfZQ53xPYd0rp+AKReXGp9AAAA
X-Change-ID: 20261229-minor_fix_spl_boot_device-198d3ecebad5
To: u-boot@lists.u-boot-project.org
Cc: Aksh Garg <a-garg7@ti.com>, Tom Rini <trini@konsulko.com>, 
 Anshul Dalal <anshul@vominov.com>
X-Mailer: b4 0.15.2
X-Report-Abuse: Please forward a copy of this message, including all headers,
 to <abuse-report@smtp2go.com>
Feedback-ID: 1447476m:1447476aU70_kv:1447476sMl9uw0KiZ
X-smtpcorp-track: CZ9Ozh4mM7WA.CpiPGj2AYAYh.b7mXKwf9Thi
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FROM_FMBLA_NEWDOM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The boot device already gets stored in bootdev as part of spl_load.
Therefore we should just reuse the value instead of calling
spl_boot_device multiple times.

Signed-off-by: Anshul Dalal <anshul@vominov.com>
---
There's another similar reference in spl_ram_load_read which I couldn't
easily get rid of. Let me know if anybody has any ideas.

Aksh, feel free to incoprorate this as part of your v2 if you're
refactoring the same area.
---
 common/spl/spl_ram.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
index 0c501cf02f2..15514be98fa 100644
--- a/common/spl/spl_ram.c
+++ b/common/spl/spl_ram.c
@@ -54,7 +54,7 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
 				      CONFIG_SPL_LOAD_FIT_ADDRESS);
 
 #ifdef CONFIG_SPL_PCI_DFU
-		if (spl_boot_device() == BOOT_DEVICE_PCIE)
+		if (bootdev->boot_device == BOOT_DEVICE_PCIE)
 			addr = CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
 #endif
 	}

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261229-minor_fix_spl_boot_device-198d3ecebad5

Best regards,
--  
Regards,

Anshul Dalal
Vominov Systems

