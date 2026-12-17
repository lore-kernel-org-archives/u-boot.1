Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A4B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=l4MazilI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cA3ZyNVt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 36FBD6103F;
	Thu, 17 Dec 2026 22:27:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xHwX7UVw-iEA; Thu, 17 Dec 2026 22:26:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 74F5E60FAD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546419;
	b=OW4foD6NMODw2M4W4JImal3v3hx2LhHvBRBGhTAHvWgWdKdecu3oQfAXmSVdSyRl/Was
	 hSuogsS/D1yxzDGfqbSL/s6i8H/AlR8UagZFhQ5rF52dmrIW8x+9nZ5SkkNP+6yclPTW3
	 aTF3kS2Q9f2NanDRi1Jih3PpGJz2lkdyHOaXFmbh/vTC9u3zGtQ2D4/c0hOIKWf3bOAWJ
	 rkRoyFn1CrF6bdRE8Y8o5OEUMTdvAZU2eEvbupyGlOQ5a9920zilTrrngeFp29mdrRBy+
	 PbAdiLHSWNgvuulPUoJ2mFeSpUcAQSV4ONmR2GU0+APEHD2H87x8mLtFiyx4xePR8kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546419;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=5OOGLb3vBBZO6iMnOHrT/fvsvIU6831ubOYDYSsmqGQ=;
	b=Etd5DVUD/DIWkjdL91IuHloweRoDvH5hvHunVyyyLxvOy7k8wNve5hTLKcjpkUA46bnT
	 B2HyETKnUQ7y+/9sJsBe1KY7VWJt/BBm8fgiPhhBBEE24cln9Oxguo7DNfgO2ms1F9hDB
	 Fs8mOButtowwxtdI9Fzbz3c/ORgyFu7fiNBJTHzkraadBxn3pfmRUo6VliVkvJV10VpnS
	 tCmMPFT11jPf+nL3r3W71pTvYDeh6Hqi4LMbvn0vat7shZnrZ1EZEdRqOANucFY8hNoFa
	 PYirp/qMaBzTPCHMaqfvtgJeuiwdBCODjqprel86k66OYXC3qYZ+WVY/IO/yxE6nNSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546419;
	bh=5OOGLb3vBBZO6iMnOHrT/fvsvIU6831ubOYDYSsmqGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=l4MazilI2k42GCnh5f6KTYZXwyN72J3dD9OEeDHpW040zYBEl/rRImN1zmagesml+
	 eEzSTkJWWvkV3URURjo12uQyK9OPsDn6NtRtuLaj9zpaVnPmtsGlGuT9G8IrwgMoOW
	 GM1hDze2dhMOIEUZ+yubyqbqyEYWzzJqYtvq+EP+WAhfJrNTtut4htrDsz374W4vJl
	 U3rLrM2pqpxuy2xwlmHWqe6geRNJrEbCyfZii0SwbxI8zb3eMOxwZaFO7OOYH0OZIM
	 5jOwbS+OVtSjPDp3RD/eeI4TejkcOOI5i0P3BtnFc4HmmZ7UDWOkgom7Gnplx8XiCk
	 tcdYUoZmetfSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 74F5E60FAD;
	Thu, 17 Dec 2026 22:26:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 07F06D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E2E6340286
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8_sFNkvHXF6L for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:26:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 35BF0402AE
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::733"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::733; helo=mail-qk1-x733.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=cA3ZyNVt
Received: from mail-qk1-x733.google.com (mail-qk1-x733.google.com
 [IPv6:2607:f8b0:4864:20::733])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 35BF0402AE
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:26:56 +0000 (UTC)
Received: by mail-qk1-x733.google.com with SMTP id
 af79cd13be357-94a08e4f95eso125812585a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546415; x=1798151215;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5OOGLb3vBBZO6iMnOHrT/fvsvIU6831ubOYDYSsmqGQ=;
 b=cA3ZyNVtAOGMXDT4gYtB+rAKcbzKO9lf4+lZwHH5ILi7owxVF0zN1tCoQ7s2LxA9b7
 Rq+S3HeNdTLBiKFFvA76q9uMnZQ+SDFP1MSBjak0PGIcyctlrdWnDLY2n8boBxXprzlc
 /rucHR1Z7K/y4IYB+cpQrUoxL2ebL/0GZ2/QxP29KwAGy/u/MEOKnmS+ZgTMcQsjAoea
 yQ1Q3ApBHRq5L8vtswA2cg+Qer/jxcapMC5WiKJKXsb/aP3MgUCz6vJQYI21TAINDwL1
 UzCUaynA7BsgenmUqS3Xx1VT0AjhIBVsU06eJctrn5W2G6HPJiXDF7iDChZeyflaZ4tm
 w69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546415; x=1798151215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5OOGLb3vBBZO6iMnOHrT/fvsvIU6831ubOYDYSsmqGQ=;
 b=mJRwxDQOWKj9cqh4nzRdHbk8uez2gXsqvFmJhpVMCnHnOzlV2FrsHAnhBecjwzYq9i
 HscrQRK8qVIIT8HWNik7g05oWnmfc02IJz/HoXzUFokc6bsjaibRzC/SWuuWnSTtxYBp
 K3AsiIboGNUTUv6bw/FHthb5FSi3A5jz3Ylt3W816qLvYPzKKYNxOkAhHD38jQRbToAZ
 R5SUjyCxVczk0l/Iaw+m2pmqQ5vdnI3CKQV5aiOZgB/jqEmQr4N5Q5nup3gl4s19Viwx
 bRKRsKkGYYwh7WLmu5OAeO+ozsfURx9+wlen1+2CZO/ZggTXPHaVsTheMWs/PPL5N9c0
 23+w==
X-Gm-Message-State: AB4q+uGgiLxc2TEu3NcvSxLyMsWX7hQ2IP70a7abMMHBSaCQ+9AroaHf
 NkrgAd38PhNZPlJD6c8tgKOoTa3FarUcwjeLRFy1GGvWYLiDb1B1dEtjWdA+CA==
X-Gm-Gg: AZFdTZffbQV8Wh+cWWgmaJHWF5IaEH64qjUhiyBNNNxjrLlYvNks1T5eJVnpi8FhDkz
 iB5RHMZVXgQvqbI7bo9QyACKVVxzSP0YTGHAhqO6HsSSXfUAI60u4TW8WqxyqQnksX+3z15MrNG
 HmZyMGCbl38pTgwcgtzyvfVBtDT+TSftv4p68RYkL9v/e6pA7l+jq4hSkMiO1dH8SPfSeZ1uXV0
 //D56f/8XYOCZ1wuYktB/zgVsXJ9bERGCiwVR1olUV4c1hjECLhX7U50qfV7qL6aYFiiRQLFHes
 cNEcsy6ekpjj5FdDHU45wo3yb5g+tkzOMGlRgZuqXhGVbP5qVUAB5KBZMye08we5XUHpn77o4Nj
 Si3gvk6GLT61VQ4dBvYPEEXz5mdD8ROfMuKRAxRKDVTcpEiSRe3Mqx12p1aS+a2zu5AnVd/TjA6
 u01wOfmvpb9jWSo4uqRJBQZgk8l5Zr1dHjJcnpknnPh4Ho8GgdEgOIhGZ7g1JGaMQeyJqQC9ANU
 MfVzUHZmU5BJxPWqar6c+pUtIGP2YKUfhfP0pNxN4/MK8CONG+VbOpqJermU2YqJ0FoW+wIKPdw
 5fXGt7hELG5PPr5xYZoiaKrBZ5K/gm6OfXRiy/4UtB8uzL/pBgpKWVO0+qaCXkLcx33YqA==
X-Received: by 2002:a05:620a:a18c:20b0:949:7c8c:54dd with SMTP id
 af79cd13be357-94f1326d6dcmr442286185a.59.1797546415558; 
 Thu, 17 Dec 2026 14:26:55 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.26.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:26:55 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
	Tom Rini <trini@konsulko.com>
Subject: [PATCH 20/25] mbedtls: Adapt the X.509 certificate parser to MbedTLS 4
Date: Thu, 17 Dec 2026 17:24:17 -0500
Message-Id: <20261217222424.834621-21-raymondmaoca@gmail.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Initialize PSA before decoding certificates and use the signature
algorithm identifier for RSA PKCS#1 v1.5. Library errors can fall
outside the ERR_PTR range. Keep allocation failures distinct and
return -EBADMSG for malformed certificates.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 lib/mbedtls/x509_cert_parser.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/lib/mbedtls/x509_cert_parser.c b/lib/mbedtls/x509_cert_parser.c
index e163e16b9bc..a030af605b0 100644
--- a/lib/mbedtls/x509_cert_parser.c
+++ b/lib/mbedtls/x509_cert_parser.c
@@ -115,7 +115,7 @@ static int x509_populate_signature_params(const mbedtls_x509_crt *cert,
 	 * supported by MbedTLS.
 	 */
 	switch (cert->sig_pk) {
-	case MBEDTLS_PK_RSA:
+	case MBEDTLS_PK_SIGALG_RSA_PKCS1V15:
 		s->pkey_algo = "rsa";
 		break;
 	default:
@@ -428,6 +428,8 @@ struct x509_certificate *x509_cert_parse(const void *data, size_t datalen)
 	long ret;
 
 	/* Parse DER encoded certificate */
+	if (psa_crypto_init())
+		return ERR_PTR(-EIO);
 	mbedtls_x509_crt_init(&mbedtls_cert);
 	ret = mbedtls_x509_crt_parse_der(&mbedtls_cert, data, datalen);
 	if (ret)
@@ -443,5 +445,5 @@ clean_up_ctx:
 	if (!ret)
 		return cert;
 
-	return ERR_PTR(ret);
+	return ERR_PTR(ret == -ENOMEM ? -ENOMEM : -EBADMSG);
 }
-- 
2.25.1

