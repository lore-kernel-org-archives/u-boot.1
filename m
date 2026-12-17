Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E4606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZVpVTW/V;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=STzNo0Yq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F26A41121;
	Thu, 17 Dec 2026 13:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mE7ap_zDfGXv; Thu, 17 Dec 2026 13:31:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D5EBD41102
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514300;
	b=c7Xd4MrL9T6xKfw51NmK7RsKQDgWHPy8IbMgZmzuCPybW2AlUUe+AoSPDn1v0zOx9gcP
	 XbLLRuEc1TObGrTB7rdMksML6UvwjfrU8WKmx4dLvLwPrR/JS7VHsQ4dZ2zK9A32j8yB6
	 XsFKMp+eKnbBO08C0lFnxjnpOsTDJf1zkJgUugFY4WGWwOwpLFaYb/uEpM74mLZNlJE3x
	 j05fwOL8SkSo4NZl8UCP8vCU7QqwtlBt1210gA4Hx/yTi8t+9bute61i5XBSqlBIlfRUB
	 T44Rqe5lY+80nZLhYjbHrX1qJ7dXcfGP1njWPg272E7qC4Yih3Dl0DMTf16DLl4XyBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514300;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9QxA/waR9KrN18HuDuVxeWFTaRqMqVST/rXF5O+T6Vs=;
	b=UEFu3UdO4H8qlb9TndBLox5KKh7fmwlsnTmbRhytJg5K+9GmcjeHgpCJ4BGYZc3SHku7
	 +IhUbw9jf+eurCVhIITw1bLywCkYp5CJxFIADUEH1qovJNEduoMhzBgDhWhynUJlKwXB0
	 inAfMyAfhxak4ondxekLiaYKSMlT82fulAGgIkVWwmN5MZhLLqpOmbJ5TqjmO77yJm59/
	 KIqIeo0CvjeCQiAe2flZlq/C+k+17DgcRBBnX3cng1WDVDdOHFLMjBWiFHK5QBu8TRCa1
	 rpciGhJ6aZbkBALz27ITXPllAa6c5ikvkQtfCIWncCiCmT8ohwyV943jCsdfWw7+aNQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514300;
	bh=9QxA/waR9KrN18HuDuVxeWFTaRqMqVST/rXF5O+T6Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZVpVTW/VS+4/S75TXklUWIdMQQ/LmPI9TX5CHZVQmOGJBcyBZOqnUtwfwbPJY+kZq
	 LraDAQjSUe3QOueMDi6BwckfWwhM9YZcgnzajQt1tcukNj9Mmaci5dW8vV5JXsa+l1
	 t9/1NZGuU2dx6Ca//HZZFDboQ7btZnJbTnLy44OQVRE4UFt7gF29dtnrXPOAGdqary
	 hFpKzvIqAz50NzcMBMQ3lK/ZadMZ/svvRpCD9QHSU3k/ch4h3raoEwv+sKo7ib2Nvz
	 tbvA+WXG8emvVAePilsiZWAdjv8NxNkZ0FbbUHxGglrYmckPHS6DTGMd4jshY/8UyD
	 SW+i5a1vRRh+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5EBD41102;
	Thu, 17 Dec 2026 13:31:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E26CFE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D4A08406F4
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r93Q83-7_0dT for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 10:37:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F1FF640712
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::632; helo=mail-ej1-x632.google.com;
 envelope-from=anders.roxell@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=STzNo0Yq
Received: from mail-ej1-x632.google.com (mail-ej1-x632.google.com
 [IPv6:2a00:1450:4864:20::632])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F1FF640712
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 10:37:24 +0000 (UTC)
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c504707acfeso5339366b.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 02:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503842; x=1798108642;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9QxA/waR9KrN18HuDuVxeWFTaRqMqVST/rXF5O+T6Vs=;
 b=STzNo0Yqz6Y/F/EzGLCvVcurcsKf2oqaJL7Jykark0M//btWGh8FFEnBrsksAS20M0
 RQ8dogCXwscAPsCUgqayc5eaUgP+bSrUZdyQR0sCll74dEJTD8fzhse1tTrOff/pVQQd
 4dr4vy7U5SOIoe4kk4EOaeIIAg6oWRyIPQhF7eWWs1rr7mngWJhdyjgj8nzjcK1SnJBT
 HbNnTFoRIkn/a6HCbnONoVzKPqfQWsTIveAyDVxdqctvEanCKT+/3y3B9nakwUfj/G4S
 8RrmBzSeIjTAB9BCoreVUHGCfrjiCKy77sPToBfx/asWWmQoYdOE374J1kmxnchXkk+M
 dmXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503842; x=1798108642;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9QxA/waR9KrN18HuDuVxeWFTaRqMqVST/rXF5O+T6Vs=;
 b=H2Q8cI+dgjUKxVGq+jdHhkgmISU2yDPzkAHDkQsZ1p2BQwoPPeXFeImffzE3DQMiQ6
 apBX3OVrGUnTagPOA74sqblXwTelRGojrxpZxYLyS9FLKgdS6kzIMT8Y8F+hYuVcCoSv
 jedONPwT6vP0dcmj0VXv71g//35RpH/8dssyHaediQ4Vex2HdItk8u5lKCSnc7EXuItk
 wQCpvETo40AVsaO/n3bIhoSlap/5BMQD8f1ZTIRCO9rGRVqnyZ8di13P6Inh1r/VjpUD
 T1hxmvLa4sSj8XytwVMfKRGcJJNPQbAhyAmDu2vhbC2bVsu5YgxARZbdIlSqrtp/6RYb
 4XzA==
X-Gm-Message-State: AB4q+uHe5BcRydLUr3ZQYcB/IHCeZYL49XceYgy4I5ImkKsmNocsvuN2
 YdniNRdeEx8RCtfms9UU8MmzEW19Dw/dqlb2SbS8MvdVaOosNR4qgmvOGs0geiygEsf0kmTmCQQ
 zg+1O
X-Gm-Gg: AZFdTZd5Xo+tEQwBqgH8jNoq/nBysUDlJ9Tw2N5W6b8+NmdfB8W5oPg8TugUw2DO9rY
 TdGdHFBQPtFNmnhJazM7Go4hSCxlS1Z3z/ICko5wQkftLWiD4J6lx3/ib31+d9KpucFs0wLX2x8
 3rSRzv6W50zyz0xRhG9uIw7pbw7FHb2RkdcZkkpoUuT7XRDgIPWLgaY0MyOWP6AGmgWWDpawMsL
 8G+BPWbP43KFWPRa5MOsn5us8pWwNkh18NdkuC3l1QnD+KySlgM15RUbgbCVqTTQ/pXZiIIhkfK
 xJSGHbpk9ejZpx2ckaVwzlktzx0Y6dU57hlMUgOQuOyIZrZxZaQzch6D75ILK10YY9Zvhag7qWo
 FEwHb0bb6FfPI/A+2wriciwDlWaxeZfbIpaoOT+w5+iuuH4trijmQpg2q2MYDyUfmMpH0GrwoZQ
 p3Yi6LvDZFN6AkkAiuUQkqjJyPB0oCiNVca+33rYlRvHf3jIuZZoqo3GlfQAPI4qZ9ylnUxddSQ
 HhJ5amP0bt8E4UoYVMIFV01SqO520iw2Db6xeKNRThaFuRHD22uM5DKA1xUy8J5/13NNdc1wVDt
 hSKG4RXTShGM8Y6TJ3dyzbPx7epRfJb9K1rS3cjaxOmznclX61wOlPdwkPh99RLmH1TdWWFZ/K6
 S8VWgFrEN1Q==
X-Received: by 2002:a17:907:b9d8:b0:c52:3341:b4f1 with SMTP id
 a640c23a62f3a-c56a32a6463mr106665066b.1.1797503842485; 
 Thu, 17 Dec 2026 02:37:22 -0800 (PST)
Received: from localhost (c-85-229-7-191.bbcust.telenor.se. [85.229.7.191])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5670f16683sm158665066b.87.2026.12.17.02.37.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:37:22 -0800 (PST)
From: Anders Roxell <anders.roxell@linaro.org>
To: u-boot@lists.u-boot-project.org
Cc: raymondmaoca@gmail.com, ilias.apalodimas@linaro.org,
 jerome.forissier@arm.com, Anders Roxell <anders.roxell@linaro.org>
Subject: [RFC PATCH 14/16] lib: mbedtls: use the PKCS#7 accessors
Date: Thu, 17 Dec 2026 11:36:51 +0100
Message-ID: <20261217103653.2814395-15-anders.roxell@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217103653.2814395-1-anders.roxell@linaro.org>
References: <20261217103653.2814395-1-anders.roxell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:31:11 +0000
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

The Mbed TLS subtree made content_data and authattrs private, and added
accessors to read them. Use mbedtls_pkcs7_get_content_type(),
mbedtls_pkcs7_get_content() and mbedtls_pkcs7_signer_info_get_authattrs().

Signed-off-by: Anders Roxell <anders.roxell@linaro.org>
---
 lib/mbedtls/pkcs7_parser.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/lib/mbedtls/pkcs7_parser.c b/lib/mbedtls/pkcs7_parser.c
index b199a8f25e27..0d68afc6ffe5 100644
--- a/lib/mbedtls/pkcs7_parser.c
+++ b/lib/mbedtls/pkcs7_parser.c
@@ -219,12 +219,15 @@ static int x509_populate_content_data(struct pkcs7_message *msg,
 				      mbedtls_pkcs7 *pkcs7_ctx)
 {
 	struct pkcs7_mbedtls_ctx *mctx;
+	const unsigned char *content;
+	size_t content_len, header_len;
 
-	if (!pkcs7_ctx->content_data.data ||
-	    !pkcs7_ctx->content_data.data_len)
+	content = mbedtls_pkcs7_get_content(pkcs7_ctx, &content_len,
+					    &header_len);
+	if (!content || !content_len)
 		return 0;
 
-	switch (pkcs7_ctx->content_data.data_type) {
+	switch (mbedtls_pkcs7_get_content_type(pkcs7_ctx)) {
 	case MBEDTLS_PKCS7_CONTENT_DATA:
 		msg->data_type = OID_data;
 		break;
@@ -239,17 +242,15 @@ static int x509_populate_content_data(struct pkcs7_message *msg,
 	if (!mctx)
 		return -ENOMEM;
 
-	mctx->content_data = kmemdup(pkcs7_ctx->content_data.data,
-				     pkcs7_ctx->content_data.data_len,
-				     GFP_KERNEL);
+	mctx->content_data = kmemdup(content, content_len, GFP_KERNEL);
 	if (!mctx->content_data) {
 		pkcs7_free_mbedtls_ctx(mctx);
 		return -ENOMEM;
 	}
 
 	msg->data = mctx->content_data;
-	msg->data_len = pkcs7_ctx->content_data.data_len;
-	msg->data_hdrlen = pkcs7_ctx->content_data.data_hdrlen;
+	msg->data_len = content_len;
+	msg->data_hdrlen = header_len;
 
 	msg->mbedtls_ctx = mctx;
 	return 0;
@@ -263,6 +264,8 @@ static int x509_populate_sinfo(struct pkcs7_message *msg,
 	struct public_key_signature *s;
 	mbedtls_md_type_t md_alg;
 	struct pkcs7_sinfo_mbedtls_ctx *mctx;
+	const unsigned char *authattrs;
+	size_t authattrs_len;
 	int ret;
 
 	signed_info = kzalloc(sizeof(*signed_info), GFP_KERNEL);
@@ -364,14 +367,14 @@ static int x509_populate_sinfo(struct pkcs7_message *msg,
 	signed_info->sig = s;
 
 	/* Save the Authenticate Attributes data if exists */
-	if (!mb_sinfo->authattrs.data || !mb_sinfo->authattrs.data_len) {
+	authattrs = mbedtls_pkcs7_signer_info_get_authattrs(mb_sinfo,
+							    &authattrs_len);
+	if (!authattrs || !authattrs_len) {
 		kfree(mctx);
 		goto no_authattrs;
 	}
 
-	mctx->authattrs_data = kmemdup(mb_sinfo->authattrs.data,
-				       mb_sinfo->authattrs.data_len,
-				       GFP_KERNEL);
+	mctx->authattrs_data = kmemdup(authattrs, authattrs_len, GFP_KERNEL);
 	if (!mctx->authattrs_data) {
 		ret = -ENOMEM;
 		goto out_err_sinfo;
@@ -379,8 +382,7 @@ static int x509_populate_sinfo(struct pkcs7_message *msg,
 	signed_info->mbedtls_ctx = mctx;
 
 	/* If authattrs exists, decode it and parse msgdigest from it */
-	ret = authattrs_parse(msg, mctx->authattrs_data,
-			      mb_sinfo->authattrs.data_len,
+	ret = authattrs_parse(msg, mctx->authattrs_data, authattrs_len,
 			      signed_info);
 	if (ret)
 		goto out_err_sinfo;
-- 
2.53.0

