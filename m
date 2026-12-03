Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F22606A32C
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 16:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=emsx6JSM;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RsjsWqC8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2305361B72;
	Thu,  3 Dec 2026 16:12:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sl2xKPaG8NHG; Thu,  3 Dec 2026 16:12:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CCCD561B47
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796314345;
	b=ZnTVo4lQjqI1NBatQrjN3G0XZsV7VmMtzkrjkR1N0QMMj/Yx+KwAt0DV8OAEAD5/+1an
	 M8USbjZcdJUDQIN6+wqa/MsEJKkeBS0EuhkrYc67NmZcROEDpVVBQXYQzHMm8oo7su35f
	 IpnPcVMulyFPH/o+uf05tS51hMUURcoI1pi2em6xy4I2biIh5O/GN0e/yOTsavOF2oug+
	 Ke2D1LLBSZ6mlkcwQ780yYOduf9k07CdPe8SoaA2oZjdscF6Bwboht1yvrEX4ZpKEgzde
	 pAQWu/RoZ2se2APyGsAdYlj4TatWnkc36QU3C+Pxo3CGBp5yeW8A1pvdP/IYpfIqGrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796314345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=6aHZCT9UpS4oYbqsHxnAN5gQChVI5IN7D835EPiiKjY=;
	b=bbJMIbfVwcW+S3/2MJdj1KkL2uLT7fsqJ42NXaDfDltgsBSYA+/yh/mwmPgoTwM7JSJk
	 t7O/AH+d/Psfbrv/37Gb/hVrIjsAHkkPk775d5+NNY1M8NBSMm/2H6igkNoRXvaVbIY2c
	 0CJe0gdZm4chwq0pBZheY4q5EF0cLQ0apNCokrMIvtI8FTBWM+zdtxDKL4cT6spBIUKQB
	 VGaZg7P2rpqtb4e2sRXlAlE3RMUNDMQbEcpB/5ojxqJCZ820Sfr1eYcqyj5KLgQ4Vejmb
	 2NsYUV9donZ/J8RxqRR49DoLHmEKsc5YIo907BFWBdSfocShC38XNdnoVlFGFeVh/Yw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796314344;
	bh=6aHZCT9UpS4oYbqsHxnAN5gQChVI5IN7D835EPiiKjY=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=emsx6JSMYheNFgYSI7DjPB8DjztSHHJsHewx+qoh2sGhOZKZ9OTARq5Ctbews+Quj
	 +tD/xQr7J1Xvah5KMFXE7KAsAOWICnbvEummP+t4nCw1N7ml9wuSMfQmOfcPDgnwwn
	 zw43F4Tp0UU6LAe3ZrIOrvT4S/ph58BweyVDaPVYlpPEf7NjCka0Bm7YVr/LyeGBQz
	 KFj7jtbJUXJBjM99q5rYr5SdUwfE+K0oALgTX3vtlQb/BynI2VQcHaXxS/nbi6+Nkg
	 58xuM1K/aoBw9hOLAgRyrLQhdVTGhCfD6RSMwUge+Fj37tYqOmm5ODIp8Mv3zeOrJd
	 msgf0JzGCryIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CCCD561B47;
	Thu,  3 Dec 2026 16:12:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id EF33C3DB
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:12:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E102B40A72
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:12:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g7J1ctsiS6Vx for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 16:12:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C8B9F40A45
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=casey.connolly@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=RsjsWqC8
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C8B9F40A45
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 16:12:21 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so125959995e9.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 08:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796314340; x=1796919140;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6aHZCT9UpS4oYbqsHxnAN5gQChVI5IN7D835EPiiKjY=;
 b=RsjsWqC82Ao3YvOLE5pCTLcup8gGF8qVGpvCQGDhLdVeufFkTj0Cy9RKPZ0g95bqTy
 nxRznIvWzUoaRa9xu7mN8KIFIgm2WtGOJIr9wQDjWhUrmMA8DYb8Z5G1hQitdeIGYVIk
 HNnNghQ55M553E3mYXp8SashYX93LCrIKT8JBNuK+SW/Hv67FR3TbTWpaFJx+XtmyaLq
 LsS+w4rgUcm5a03nsNxhjZ6hVCPqLGHT9hIRHBNP0Bu2/AJAmOQai188HtPzgvH3v6jt
 FBpFVj1vkqyoHfRjiaRSStXsCYWN/t1r1CjVqSQbXRTg5znONDtAr5voxyIlnMUbn2xn
 9fXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796314340; x=1796919140;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6aHZCT9UpS4oYbqsHxnAN5gQChVI5IN7D835EPiiKjY=;
 b=Yipi0znUjl9QORnuY0/CrUhK4k+c1HXIghLBmsKgGlG/PMIEqjZRzwZ9ZmNAXysOgu
 vUVT+mkvlk2E1B0VrylSxsRlix2drxUh/otTNolNmDiGUNIXMx9YEQIDYFVv/8wl5s9M
 ulOjaJlZ0l7QxoVziColHNDSb9vaHIgiUdgNR+hFkrpArtyUD29wRFpbK1fEMrB7T8Jc
 YmT+DXhKNno6XBJ8OWuInbxrzC8IhoKfI/87wb6Ee2ZTboxNt2i/Z9Rk6UmEGBNgk2xu
 cDT/7r2oepOi8uYXIYvC4O4yKeGl2wNT0c6801asMuLkhJK9vQgbCSlZCVNG41MKj0dj
 Xg4Q==
X-Gm-Message-State: APuU4Z+oO4pEsx7KzDigtPH7RYf4ADFTdH5lfB65m3CCFefTF9zFuREe
 HEuZIDSsyCJvF5hLn5UZAFMvoeSpXe/ES1k1erBybYioSGsKpEH6v1B7t737SRVjPOM=
X-Gm-Gg: AZFdTZdXL+uw+qiOExRz1mBwYATUwgNFenqoc4mT0Fd/HTdIS2FYxIyar0UejjK6vMV
 KLk1SHGTWlPJc/pwFpUsAvcNto5NPVuemDpYqvH96Lt0+2xlOvRRZTcXNECa1xHLTo3PQqIgm7x
 TR89rcyTre2wLyU9Fh8Emksfm/KaI91y6r3FBdg+1bCAEoPli+eF9gkGihaqe+lpyYL1JRA6g83
 jkU2qE+Xyd0aFUzW4Yb+uqFX1wTj13SiZZkGl6PvY19lhavBsQfHnVIqmReJ3+bEnWVALQwb4J7
 mfG7JQ0cDHD8TySDsIU0HaWqOjU/bkU7yXjHB38PuKik96o1FBEQlhJHoBLdkyGUCGZC2sYtBqs
 3S7R4hcTtMOnImT4MS3wXz5UgRK/HnT/gt+LBmNN8cuz1N3o9dNVTtIn9wtKzHcmobEMH1u+x+j
 QWWqeuPf5goxW+Mcj55FBInSVaE/LHTZqjZRmx9TjQEFsFjvKhp3Zwuexg4ieFw0Btwf0dPjHNG
 kysAQytJzEfNFM13ct6+jnCQlxXV8rlk4boYA3IP5fZb6qXZTHKbnWIVPC3eO2k9WbUf7892WV3
 QcAsvp+IaGPTX6lqZzY9STPUlgbeOKu5Ds40vgSX4HMpKRL6encR9aACpN6HOR7i48Fe32gGBr9
 +nJKl
X-Received: by 2002:a05:600c:4f16:b0:4a2:47:b79c with SMTP id
 5b1f17b1804b1-4bb8882a66emr954846325e9.32.1796314340073; 
 Thu, 03 Dec 2026 08:12:20 -0800 (PST)
Received: from lion.tail248178.ts.net (p549d4b82.dip0.t-ipconnect.de.
 [84.157.75.130]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00890bcsm82678285e9.7.2026.12.03.08.12.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 08:12:19 -0800 (PST)
From: Casey Connolly <casey.connolly@linaro.org>
To: Casey Connolly <casey.connolly@linaro.org>, Peng Fan <peng.fan@nxp.com>,
 Simon Glass <sjg@chromium.org>, Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org
Subject: [PATCH] dm: ofnode: reject negative index in parse_phandle_with_args()
Date: Thu,  3 Dec 2026 17:12:06 +0100
Message-ID: <20261203161209.2440906-1-casey.connolly@linaro.org>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When not using livetree, fdtdec_parse_phandle_with_args() is used
both to parse as well as to count the number of arguments. This
causes inconsistent behaviour in ofnode_parse_phandle_with_args()
and oftree_parse_phandle_with_args(). Catch this so we don't return a
positive value when index is invalid, matching the livetree behaviour.

Signed-off-by: Casey Connolly <casey.connolly@linaro.org>
---
 drivers/core/ofnode.c | 7 +++++++
 test/dm/ofnode.c      | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/core/ofnode.c b/drivers/core/ofnode.c
index b5d13c43db13..e16df3617326 100644
--- a/drivers/core/ofnode.c
+++ b/drivers/core/ofnode.c
@@ -1052,8 +1052,12 @@ int ofnode_parse_phandle_with_args(ofnode node, const char *list_name,
 				   const char *cells_name, int cell_count,
 				   int index,
 				   struct ofnode_phandle_args *out_args)
 {
+	/* -ve index causes inconsistent behaviour for fdtdec vs livetree */
+	if (index < 0)
+		return -EINVAL;
+
 	if (ofnode_is_np(node)) {
 		struct of_phandle_args args;
 		int ret;
 
@@ -1084,8 +1088,11 @@ int oftree_parse_phandle_with_args(oftree tree, ofnode node, const char *list_na
 				   const char *cells_name, int cell_count,
 				   int index,
 				   struct ofnode_phandle_args *out_args)
 {
+	if (index < 0)
+		return -EINVAL;
+
 	if (ofnode_is_np(node)) {
 		struct of_phandle_args args;
 		int ret;
 
diff --git a/test/dm/ofnode.c b/test/dm/ofnode.c
index 0f60c2a6281f..892b5400ab06 100644
--- a/test/dm/ofnode.c
+++ b/test/dm/ofnode.c
@@ -330,8 +330,10 @@ static int dm_test_ofnode_phandle(struct unit_test_state *uts)
 	ut_asserteq(1, args.args_count);
 	ut_asserteq(12, args.args[0]);
 	ret = ofnode_parse_phandle_with_args(node, prop, cell, 0, 5, &args);
 	ut_asserteq(-ENOENT, ret);
+	ret = ofnode_parse_phandle_with_args(node, prop, cell, 0, -1, &args);
+	ut_asserteq(-EINVAL, ret);
 
 	/* Test ofnode_count_phandle_with_args with cell count */
 	ret = ofnode_count_phandle_with_args(node, "missing", NULL, 2);
 	ut_asserteq(-ENOENT, ret);
@@ -425,8 +427,11 @@ static int dm_test_ofnode_phandle_ot(struct unit_test_state *uts)
 	ut_asserteq(1, args.args_count);
 	ut_asserteq(12, args.args[0]);
 	ret = oftree_parse_phandle_with_args(otree, node, prop, cell, 0, 5, &args);
 	ut_asserteq(-ENOENT, ret);
+	ret = oftree_parse_phandle_with_args(otree, node, prop, cell, 0, -1,
+					     &args);
+	ut_asserteq(-EINVAL, ret);
 
 	/* Test oftree_count_phandle_with_args with cell count */
 	ret = oftree_count_phandle_with_args(otree, node, "missing", NULL, 2);
 	ut_asserteq(-ENOENT, ret);
-- 
2.56.1

