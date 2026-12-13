Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A456606A31D
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 04:12:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vbZSG6+B;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=loXzAMYS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEDD880F85;
	Sun, 13 Dec 2026 04:12:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KotGj95c18vm; Sun, 13 Dec 2026 04:12:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 050DA80F81
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797135175;
	b=KCYAKh52vJTke6WujR+x27CPdQlhTNYHAiyc1fPRIQ/dX7EjR6puL98EFH9pWGDTCzcI
	 XP5PL4vNTK2kQx7KjIiQLYsMhTpJ0jLadvK+X3yzCG3zmZMEPNbcs+FVsxQdVYvFUEX+t
	 6xsyz4zuKBPwQmmIOJNHwDK7hgp53LGaWteqPUxlg6ylwp0Bb8blhR5KoJY/A+jB7WNd0
	 0HlFA2yOdQ5SqOGV8XHDmTxKAJpdTonQdrn9Gpui/DE4JA4M5sQ8EnoZyymUTJjuEhafb
	 /iT4813I1mstxuq9HXkACUIamwAxeHN+MTX5IhETOlkxYC40LRnW72crZjY8zcoeGFQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797135175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=72RlcRe8gXR2FTbdFpNA4PY0GXtM9167D1fXaFMKzJo=;
	b=bGQfkY7hNscV9dKYNSF9X7S4yV4Z9ajSPI/QFrkAKRHEHrqQd+MQHjU8G50JV0Gm9K67
	 9EEp1xYzamJ03VkLV9ntXhzlVJbLBIJ25AwJWbE6CJn4uIo6b+GfIiFA8kEqZIwcpqkzi
	 Ll/pbaPxZOOdpHd4ndZehNfNnONR8K4sgcgredFT/y26MT3MVM+gqPLH6gjkrs9NogJS8
	 /+MlgVY6UNWCUIJOUxN9L+z7MmELVsrEpl2GnWPw1p6GzZPbMxLnEbpSMrD5FIK9ZAl4w
	 gaKRZhQQa7+2aX2Q/VWBGraYk4c3TpWt3F+qfAmWfdzd/nFn27EEqk+X8Ya/YWRGpfw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=loXzAMYS;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797135175;
	bh=72RlcRe8gXR2FTbdFpNA4PY0GXtM9167D1fXaFMKzJo=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vbZSG6+BsyU1+yae6e5cUY8vQZIGoVP1HT1Il3IcLDF7Gjj2lwlGmNeXAoU5glAz9
	 yzEBTTbmFpBZjufkKgvnWTAoJ2/Gy1iXAUA1nfxotMR/kjaljR7uqhXHGi6IQsEWR4
	 C/7GV5/wP8i+OAzf684EohAlDkTb7W4TYwAbQzk7A9CX9Wh5Woi5VxjKAoaI/NBwFU
	 QJz7LBGPT8OONKH602YhlHae3Htv6sKHJ7G0phdcVmqpe7BuFVtC/pFqFFSASn5uhm
	 Ie9a9PTeuXNx0jzC9kZJTy2472OtI9yqyMwj5FPfWVS1x2dhRGLBB1w5h3E+FIJ9P1
	 HgruMwGJv+fLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 050DA80F81;
	Sun, 13 Dec 2026 04:12:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 086892DF
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:04:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E24FA80FD8
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:04:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ex85JRKRXWsz for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 00:04:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E80C80F4E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1334; helo=mail-dy1-x1334.google.com;
 envelope-from=william@wkennington.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=wkennington.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=wkennington.com header.i=@wkennington.com
 header.a=rsa-sha256 header.s=google header.b=loXzAMYS
Received: from mail-dy1-x1334.google.com (mail-dy1-x1334.google.com
 [IPv6:2607:f8b0:4864:20::1334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E80C80F4E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 00:04:45 +0000 (UTC)
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-386ab9ab619so3390343eec.1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 16:04:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=wkennington.com; s=google; t=1797120285; x=1797725085;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=72RlcRe8gXR2FTbdFpNA4PY0GXtM9167D1fXaFMKzJo=;
 b=loXzAMYSz1+HAWCOK77fDi8NGfch48m3Hkf+INfN+3h65qDKgsBIeyv/q7JwiF9qaV
 l1g2ncZ0Zg7AHpwDI5DxleIn8hYBhj/AkXM0w5LEgW5Cx4TqVjUM7eUjB5v0jqK54/OC
 Bz1xB0kBPqvl33ajg/lFn8dvO3lda+F7FKket2ahuuGSeX6PJQ94QRoSzfnyOvmQ361G
 lY9XLk9TCyRvFGf89n/kDU4L/D5BOovhwfugKAdVunQ/E0FxFHLwPzuL+O8USmeooxn0
 mh6SH3416m73gsxls2rq5mxVFeNMVS9xzgZ2m4y+zyejbNEDWgMcrKOKYc+0Q4caZsaf
 +Q6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797120285; x=1797725085;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=72RlcRe8gXR2FTbdFpNA4PY0GXtM9167D1fXaFMKzJo=;
 b=twKcYvL18ZYSAZIveAG7mgw8a2cahQWYjFAUtFIWvYRhPWuXjQ/WDne3O9LwQwo6PI
 AsUVU2T7MVwpplSEClX4iKTGovFg7XFkjtmyUyhtZ2jJNDMZFUcvrQ6JYA74fRrnvG+W
 9OyOK55FxO0Q5XdXtNnertkSUXUEvDcWR0FwI1WHBWU6VQtpGwxDT8XdF/ydxi5b9d8d
 ULxXPkeFIEc1Jtgve8tkvT4YJw+x4t+A3fWRhGPSzr5HXvkuEs1mFWXb947Mf3wGtHOJ
 QQxKOROiyV1tIYnEtd7mFBI85Z1Q/S6IaoSWcp+OH5mh47TnO7W/u09zwrY4WIXS8kX2
 MIpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFvs09j/x+Ks2C6FcKViFUi2btfV4xN+g2HjCzCIdvCboinInjx2Th4W8GmI4McUbc94aK+4ag=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHtZ12qpabPcldY17EYjHyins/JZrepTr4dwdwo0Zw0sztj+rZm
 k8oifJiU7BD1WLEUk+rSC2Eh+Wh6tAe5v6s9o1WWsOmvntz0bfxw4pqLNqDZ2SZ2phY=
X-Gm-Gg: AZFdTZf8/V8ur3UGMbsr5mB+kNWf+f/pN2DlmTQQpBcpUI4Xp32+8onNGAOaQBJKdec
 v1/4GYwyVtq1kU+rRZ/BJoFUdG4xkV7d2dpZxffquc7CPZ+igLGBg6aD7IJ9Fq+t9pMk8HPeB1g
 Yb1ImhgWDujKEk3uYfiDR6/dy0yKCZ7VseeenCSpQVWnfnZtPTSyHramTCvMl21SkNMqGnHECk7
 uSa0WvvuQxIJLGFTIuh4m9gOz55rbnCd2HITPOKFiA/eoQEKCJBw3ulHLAhze/4rs7C+yQlcGUw
 eIw+IGmk97a15BP2aV0SZy1Fbn+V9ZgrTUi2S4kTP4aqt5kKP+J3/aksRpAWG/6Tj0SA2YhJ6Eq
 /yVMssrT2zUpSlchYB7ON9ZXxqrs0NeNdpvv/OokTFEGOJzQhpdkoNPaH903NGBdvCqrLR5ll1+
 99cunKCXQ1oQxDdcSn0CvvXhl0NXOOaEU7mXx7CGeOJtYL4q6DxCx0dY99EcxQl1xQBGGaIF7yA
 8jqP/ZACbOuDiyPgkSAsG3Lgr+e8r5yb8+v8/cEJG7KtAEkOGA+mYQ/S/M2jzPtJKCmg010LkdI
 GAZHzyYC5B1TNrcrBJxc3Qa2exY2Ky/f9YuD/5qOG8ZT951d5dj0J6ZSyix31rd3gbOHNWJRl19
 U7jqJxRVpBQ==
X-Received: by 2002:a05:7300:7fa4:b0:376:19bd:2af9 with SMTP id
 5a478bee46e88-389f61e2fb5mr3582941eec.5.1797120284846; 
 Sat, 12 Dec 2026 16:04:44 -0800 (PST)
Received: from wak.svl.corp.google.com ([2a00:79e0:2ed2:c:7d3f:6ead:9ae3:7cf1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f76aad68sm11593948eec.12.2026.12.12.16.04.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 16:04:44 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
Date: Sat, 12 Dec 2026 16:04:44 -0800
Subject: [PATCH next] net: lwip: wget: preserve non-HTTP URL schemes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-lwip-wget-scheme-v1-1-17fff4a8621a@wkennington.com>
X-B4-Tracking: v=1; b=H4sIABvhHWsC/x3MSwqAMAxF0a1IxgZswA9uRRyIPtuAVmlFBXHvF
 odncO9DEUERqc0eCjg16uYTTJ7R6AZvwTolkxRSGTHCy6U7XxYHx9FhBUOKsq5mmRoxlLI9YNb
 7X3bkcR/Uv+8H6cvAV2gAAAA=
X-Change-ID: 20261212-lwip-wget-scheme-e20576f2d821
To: Jerome Forissier <jerome.forissier@arm.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Igor Velkov <iav@iav.lv>, 
 "William A. Kennington III" <william@wkennington.com>
X-Mailer: b4 0.14.3
X-Mailman-Approved-At: Sun, 13 Dec 2026 04:12:52 +0000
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

parse_legacy_arg() only passes through strings beginning with "http", so
URLs with other schemes (such as ftp://192.168.1.10/x) get rewritten into
http://ftp///192.168.1.10/x and trigger a bogus DNS lookup for the scheme
name.

Pass any argument containing "://" straight through so parse_url() rejects
unsupported schemes immediately.

Fixes: 3c656c928bd7 ("net: lwip: add wget command")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 cmd/lwip/wget.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index 63f6cf4bd8f..ba7c065a5f1 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -148,7 +148,7 @@ static int parse_legacy_arg(char *arg, char *nurl, size_t rem)
 	char *server;
 	char *path;
 
-	if (strstr(arg, "http") == arg) {
+	if (strstr(arg, "http") == arg || strstr(arg, "://")) {
 		n = snprintf(nurl, rem, "%s", arg);
 		if (n < 0 || n > rem)
 			return -1;

---
base-commit: e6b2e81e44a2945881c2f7982f9fdc49c4b796e0
change-id: 20261212-lwip-wget-scheme-e20576f2d821

Thanks,
-- 
William A. Kennington III <william@wkennington.com>

