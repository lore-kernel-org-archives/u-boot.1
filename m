Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D30B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fOh8U0Sh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvlcADYW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57D7D820A0;
	Thu, 17 Dec 2026 22:26:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ECUmKdpmzd-J; Thu, 17 Dec 2026 22:26:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3045181F63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546396;
	b=nrfnUxUJR9BoWA5jzUakkSLufZ+zj2/ZCCcAbXnKVN6m67AAxb+yW7FfrPlsEgWFAYjF
	 6B3QoHjeqgzBoarZ+FNCxzLM8EXoqz0F3ob7ObykQOQe8vG2xHC31+mqODME+OwLGspjk
	 TCUCODQV3pPbHGeyUdztf0Ri49Go/1ycjwII2omdTgltnLY/D0GLL2YY73Jpxhyf8QvEp
	 IR1/BQlHy2RfTkCyFotNF0luk4wbjAqLfMet4/3AI5FMJzDAThv5JYpfKAATfX+grDfb5
	 6qHflW8db9hLbkTEY+E0dHOJtHu8q0516StH4l4Pz5Fl+3nhX0tcD3MDsWc95arSPRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nvRiWY78OPrFt9RinghwAm84xj5EprzZY452wVWxeoY=;
	b=fpicDNr38zuZ8HHrf46E7Gg4bdvzvwYk/LbFn3TPk3oPMZ8XakSk3p8Vx1yQbzEGWOKs
	 ZQmToGbmjbZzgoH+Q/udJUtOTkcLeZhibyqrnRIVDZ6PWMZwGHNz1wxTi2Iip6GyNDfw1
	 oUwiKakUMBSAxxBA7nOd04xW2U5iViU6DH53QWlMBy9ZNtV84CpXngkwONtjGUPWYYk//
	 wYUncAqUcKdEAkE9oVjTGn7QeM6f2zqCE9Y17QTjjio++TSFGeJOo/M0LcTe2JPEPkLf9
	 qq1E57YD/eJArzN0nOmx5V/PAWfQyAoDyERQe0bisOJQQm5xU2i2Cjgop2151sMycdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546396;
	bh=nvRiWY78OPrFt9RinghwAm84xj5EprzZY452wVWxeoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fOh8U0ShjMoapGW9YDJkaVjh5HRQUpw0dl7dNba2mSBV3fiDnepvYC1gynzc4IbuS
	 m04aei7RPpmNU/qCa60OO81Uv6MjyUC5HPfAktSMZXASB7ccdMvxrvQ+93Y6Wij9pM
	 VX5r3RQIGHa2B6FWUZ73cE9yuhxgPhP7GlKeZ2NirJYQHJZMvdMIcD1tn31K7M7TKz
	 rMfBHgsQNz7/kr0SdFQ4DLPriv34Brrxq5dBjcMWDapNSIM3hmeKEYwmjScLjj8g6y
	 qfkF1h3n6dvP7qpu1Ton2vyCIDCG2vTqob8mGTQ8R2oHnqha9at30KTn2cPyJIdKrY
	 1n5MlcIUYT/JQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3045181F63;
	Thu, 17 Dec 2026 22:26:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1C4861BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0262B402B0
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FqOkh6fDwZSz for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E96C740286
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::733"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::733; helo=mail-qk1-x733.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=xvlcADYW
Received: from mail-qk1-x733.google.com (mail-qk1-x733.google.com
 [IPv6:2607:f8b0:4864:20::733])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E96C740286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:33 +0000 (UTC)
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-94a7abed56aso127679685a.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546392; x=1798151192;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nvRiWY78OPrFt9RinghwAm84xj5EprzZY452wVWxeoY=;
 b=xvlcADYWskjPIaV2os3QCfT8bk1yrlihx2Qvsj64FkuDUtTcfNoDI0sq903Ag5Gb0k
 uCeCg5BJk92zTdmLqQDM2BQOrWdU/BwfkguooBza8zcTXZiGog5AA7dh0Xcg9JxYTq2W
 UBsucNgFfpyjiZTmAp78aaif9CB5NKUfoxlXZzltCZl7p7U3Wk80VPl6jugxIK1idpk4
 LJW60rJTZmOTBD+fPD5fispR6sPuZ8AAQT4fmyQYG6+7tFCmL3HDeyVTrbI3gI6VKkIn
 p6fKSvVHktExq1jt9CDoJYlVHWTPwEGIgZD2v8+56OF4+1CAskLJWdQF+eVST5WCiuB+
 Em7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546392; x=1798151192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nvRiWY78OPrFt9RinghwAm84xj5EprzZY452wVWxeoY=;
 b=G9WmhgKYp4qROyxaxdJrqnYfwRpKz3CL9006i9sxr3kKhs1MUfuiJZ47hab52Ow+61
 4AwIOkHyXF90Hn25e6q6is/vAoOcYMOAHDszmzfM45SLWfMnoxpEQwBCzdkYhTgWj4q3
 IC49ih7ZvO+3zyfW8+vUoN+dWfaJvvpLzk8JU0aS0q4CdPW06p5GIQVru2CfF6ODhZG5
 ZWTgISIAdeIGgVtOCJgENTkCOn/7SBHE+ppSePgn0dw/vy4aGFOD5TDCclILl1htNn9B
 93c5uTkymYID7QWZLXTTJTa1yT5DCp68q+OBQIeQ2Mo1/Qck2qexxLFN8vP8pmXWiE+r
 vP/Q==
X-Gm-Message-State: AB4q+uG63EQP8GgPLbK9pCfSSUSbbbPSbOJNzKISZLG1nRkC/njaWuaO
 uUChyBexM4BtbmlyG8ST8cVCT1iX8ddPrcJJ1FN4XfcObSLudU9Hl1/OfT1Y5A==
X-Gm-Gg: AZFdTZdaDlvTB//zwrDxde5wsM4102WuzP7pQwCdtrHljEKH5QVC3MqCWSrGHr7bJZ3
 V5ZM8GsBuM8nBnC2s0y8e2VIZN9O5UQtzCaMxwX8m8dTaIB93L7oyTL7tr1jgWvU0qVs/gydE6t
 48neZjHJGwBUiJ081K5TnOjRizGH2Rmk8ph5gXwOszOpSq4R6Oxkl68WmMNFWDUwl9QMaiuohTA
 wmEg+mC/Lyi+//28bng+AaugyjHrb5prBsqixl7TTbPABagYr9hkrv/D3lcnBdRokXFgTElr9kb
 rozedHXJHeiJifwzimbhAJ7YHlm0qDIxYywBndcZskwh1z8nltTu/ujy+y1nlcFRSCnrbUZgTai
 A7uKpFlf2GEKhK1uhynfE5DrBS9uEUrRw5x8YZMRk25uIB/PFlf8Y1C4L4GdNZJvUBIB7pWXVg3
 YMQk0jUGbqaDXdALsu+lI1PqNFkg2DwpM68uCtiutMrcqKEGRvkC28akOHCAcqYXsOH+jcskXX4
 N8ydaB3mB2dKVxMpj2vlQYZgMi4tDicmV4XC3yMRc/w2RT+Ew6a2UK2N4Jjys2Mo0SpCX0w6y/j
 uSIPzIb89RTFO669YcK9FH9ZNzm1+TFJ//Bdz7Z1Sf60y/3BP5vlNgWKtbtbwa7b+VrP8bVSMUo
 vWHDqBdyxkr1vefE=
X-Received: by 2002:a05:620a:4495:b0:94a:8bf:19b2 with SMTP id
 af79cd13be357-94f124d7b25mr663767585a.31.1797546392305; 
 Thu, 17 Dec 2026 14:26:32 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:32 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>, Tom Rini <trini@konsulko.com>,
 Philippe Reynes <philippe.reynes@softathome.com>
Subject: [PATCH 12/25] ecdsa: Handle removal of P-192 and P-224 in
 TF-PSA-Crypto
Date: Thu, 17 Dec 2026 17:24:09 -0500
Message-Id: <20261217222424.834621-13-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261217222424.834621-1-raymondmaoca@gmail.com>
References: <20261217222424.834621-1-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MbedTLS 4.1.2 subtree update brings in TF-PSA-Crypto 1.1.2.
TF-PSA-Crypto dropped the 192-bit and 224-bit SECP curves in
1.0, so the software verifier now rejects keys that lib_ecdsa still
expects it to accept.

Return -EOPNOTSUPP for these key sizes before looking up the group.
Keep all ten P-192 and P-224 vectors, including the two invalid
signatures, to check that an unsupported curve is reported regardless
of signature validity.

Direct callers of ecdsa_hash_verify() lose support for these curves.
The FIT key parser already restricts ECDSA to P-256, P-384 and P-521.

Link: https://github.com/Mbed-TLS/TF-PSA-Crypto/commit/8ee68ddd2b1685718f91597af7507ec73d1a6b90
Link: https://github.com/Mbed-TLS/TF-PSA-Crypto/commit/050bdcc94b70e82929dae6e4541987629542fad8

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/ecdsa.c |  4 ++++
 test/lib/ecdsa.c    | 23 ++++++++++++-----------
 2 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/lib/mbedtls/ecdsa.c b/lib/mbedtls/ecdsa.c
index faf440ac607..969a0d51d54 100644
--- a/lib/mbedtls/ecdsa.c
+++ b/lib/mbedtls/ecdsa.c
@@ -41,6 +41,10 @@ int ecdsa_hash_verify(const struct ecdsa_public_key *pubkey,
 	if (!pubkey->curve_name || sig_len != 2 * len)
 		return -EINVAL;
 
+	/* TF-PSA-Crypto removed curves with 224 bits or fewer. */
+	if (pubkey->size_bits <= 224)
+		return -EOPNOTSUPP;
+
 	for (i = 0; i < ARRAY_SIZE(curves); i++) {
 		if (curves[i].bits == pubkey->size_bits &&
 		    !strcmp(curves[i].name, pubkey->curve_name))
diff --git a/test/lib/ecdsa.c b/test/lib/ecdsa.c
index bc7737837e5..b1abf68a2f8 100644
--- a/test/lib/ecdsa.c
+++ b/test/lib/ecdsa.c
@@ -33,7 +33,8 @@ struct ecdsa_test_vector_s {
 
 static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	/*
-	 * secp192r1
+	 * TF-PSA-Crypto 1.x rejects both secp192r1 and secp224r1.
+	 * Keep their vectors to check that the backend fails explicitly.
 	 */
 	{
 	.test_name = "secp192r1 sha1",
@@ -45,7 +46,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "98C6BD12B23EAF5E2A2045132086BE3EB8EBD62ABF6698FF",
 	.s = "57A22B07DEA9530F8DE9471B1DC6624472E8E2844BC25B64",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp192r1 sha256",
@@ -57,7 +58,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "4B0B8CE98A92866A2820E20AA6B75B56382E0F9BFD5ECB55",
 	.s = "CCDB006926EA9565CBADC840829D8C384E06DE1F1E381B85",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp192r1 sha384",
@@ -69,7 +70,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "DA63BF0B9ABCF948FBB1E9167F136145F7A20426DCC287D5",
 	.s = "C3AA2C960972BD7A2003A57E1C4C77F0578F8AE95E31EC5E",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp192r1 sha512",
@@ -81,7 +82,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "4D60C5AB1996BD848343B31C00850205E2EA6922DAC2E4B8",
 	.s = "3F6E837448F027A1BF4B34E796E32A811CBB4050908D8F67",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp192r1 sha512 error",
@@ -93,7 +94,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "4D60C5AB1996BD848343B31C00850205E2EA6922DAC2E4B8",
 	.s = "0F6E837448F027A1BF4B34E796E32A811CBB4050908D8F67",
-	.expected = -EINVAL,
+	.expected = -EOPNOTSUPP,
 	},
 	/*
 	 * secp224r1
@@ -108,7 +109,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "22226F9D40A96E19C4A301CE5B74B115303C0F3A4FD30FC257FB57AC",
 	.s = "66D1CDD83E3AF75605DD6E2FEFF196D30AA7ED7A2EDF7AF475403D69",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp224r1 sha256",
@@ -120,7 +121,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "61AA3DA010E8E8406C656BC477A7A7189895E7E840CDFE8FF42307BA",
 	.s = "BC814050DAB5D23770879494F9E0A680DC1AF7161991BDE692B10101",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp224r1 sha384",
@@ -132,7 +133,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "0B115E5E36F0F9EC81F1325A5952878D745E19D7BB3EABFABA77E953",
 	.s = "830F34CCDFE826CCFDC81EB4129772E20E122348A2BBD889A1B1AF1D",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp224r1 sha512",
@@ -144,7 +145,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "074BD1D979D5F32BF958DDC61E4FB4872ADCAFEB2256497CDAC30397",
 	.s = "A4CECA196C3D5A1FF31027B33185DC8EE43F288B21AB342E5D8EB084",
-	.expected = 0,
+	.expected = -EOPNOTSUPP,
 	},
 	{
 	.test_name = "secp224r1 sha512 error",
@@ -156,7 +157,7 @@ static const struct ecdsa_test_vector_s ecdsa_test_vector[] = {
 	.hash_message = "sample",
 	.r = "074BD1D979D5F32BF958DDC61E4FB4872ADCAFEB2256497CDAC30397",
 	.s = "04CECA196C3D5A1FF31027B33185DC8EE43F288B21AB342E5D8EB084",
-	.expected = -EINVAL,
+	.expected = -EOPNOTSUPP,
 	},
 	/*
 	 * secp256r1
-- 
2.25.1

