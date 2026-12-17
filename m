Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EBF606A334
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 22:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HgEvQq3S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NrX8Y8F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D75F61054;
	Thu, 17 Dec 2026 22:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBEhahnLQ_qB; Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 75A336104C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797546428;
	b=HmnyXsxrKBSJ9xNCzWlH11oVjyh10MXHnEob9kxIDmnXiuCavs+DkVLwN905996TWjcy
	 8MF0SqvP03FgOcJdjLne0C1U7WxZazfVUjxASefZCKY6weWDAFjAM/E/JJCqx9YRGyj7+
	 FmiHOVYR7eYAn25GSrX1oD2X/vTWNLUs1JeBZHPLboCQDON9A6gnCAY6GhzK0c3wBPwI+
	 pf4HnQaqNr0+TtT7mh/VQ6+lWNjp5QSATcHxUCfGT5mLPRxr1uxeqLBlyfvoLOKM8E07p
	 Sl9mHJK5Q4ISTpxY3tyQ0QaDMo2N9ikDoYhX97kxSXdWj/ycC89BTUvcAw2TRI0TWFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797546428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=4s1XgLxMPfZDanGBgEOeLwsFmrmzxJvFKTKSFtc9YcI=;
	b=YRO+K4EUAvRPazuh+qLj50LeAuU0a/vGRn0FgN5kBqv2HRoJ2zwMoHg+KhUAKBXRgNir
	 vt1BE4PMm5BRVdiI2F+mcnj3+UkwKQZcFbnEmxRFXXIGuBgCQALJ0xKrD0r3FKNQhh06q
	 WWi34HDddLU0nZ/ZLdrJEHufX84PZofr1YU2VIXux4e3lY96B1JMWCBrsh/lBIahes5AL
	 7tQbm9FnlflJzxQpNJ59nFUBn5BlvGpQC2TaIMJr45Yq/XKAOBFbaKggCOMfqbB0K2Bt6
	 lnXP1UHAGTM7X6XNxLEs0vNZEISXPRfThOaECZ7wKK/+Dw4uqJN/F30PHep3taUnO8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797546428;
	bh=4s1XgLxMPfZDanGBgEOeLwsFmrmzxJvFKTKSFtc9YcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HgEvQq3Segk/FUCtE8dLVH/PHAhc/ypSDamKhqRVFgTnDFhM2ABig0bsX0nbyFz9T
	 94ex5n/mop5AFSLLRu/bheCM0M0kqkgo7de8zLsFRTY82Df0qEfupYHU0aDUFiIGEg
	 08AAtRc+MM/vadg17TxK1lbtNIICA6lx+28b+B2uEhRaRgKBz0cYzSHfIpMmFuh9Mx
	 TSt7EO0s7IHU5uAURlTofRmHPocs01NAo3zfth4LDEQco8P+IR1k0vml+o5w0dAveO
	 CEmUgfDklnwIugxlONPaEhfz5lf8Ny1wrT+4sgT8rjelv3BZtGfm0EOQ/9so/euP8S
	 Ftd6zAxzDQWpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 75A336104C;
	Thu, 17 Dec 2026 22:27:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2EDB7F3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 14DFB40D3B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c6b5KfxNWsBe for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 22:27:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 63ED741002
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72f; helo=mail-qk1-x72f.google.com;
 envelope-from=raymondmaoca@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0NrX8Y8F
Received: from mail-qk1-x72f.google.com (mail-qk1-x72f.google.com
 [IPv6:2607:f8b0:4864:20::72f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 63ED741002
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 22:27:05 +0000 (UTC)
Received: by mail-qk1-x72f.google.com with SMTP id
 af79cd13be357-94de109e147so4672585a.1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 14:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797546425; x=1798151225;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4s1XgLxMPfZDanGBgEOeLwsFmrmzxJvFKTKSFtc9YcI=;
 b=0NrX8Y8FLgZm9+RI83NOl1qv2pSSuUbzMc6svKE564pv2lmtZm/ih8V9Omaf4Rykq8
 oS9l5AU8N0/4sjlTtS/c/YAdk75fUdXXIQ/DBK7ym5b52rXAMg10ofUkmaCGhrArei86
 GG+wHryc7b/UBgp750KDPzT6GpWFTYux6EByge1Tq/r+5aumyWMa0ioX9whjdhh6TFUU
 blEEJDdkQ8pjHM16cVSn/zANfQyn1VdSS6rtMHLpbW9GRbJshFB9MoFTLtU4pz/92aR1
 //HEKA0DPCgCE52L1AOzVZU/ECszeqlCwlo8siZUcFviOPV/sy2kE+01TvNNJ57lor9d
 AfPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797546425; x=1798151225;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4s1XgLxMPfZDanGBgEOeLwsFmrmzxJvFKTKSFtc9YcI=;
 b=slCKP0ls/+lROOuRf1TBhUvYUij6xBIr9+Yw3FBcpl8J8LnBrgyYD6O33Hed+AIYIj
 GTj5IEQdV7/yXPetmWtwbMj3DRI1jAKPEakVUlNcQKkKySNx8cxSd/+lexzHy1PzAUls
 RZRbcnttUppLaOXm9cjB8DX8lxcOkIF1ZDxKFFp9uYeOzHO7PTVkv1f5EQHs3Rwr1O68
 sbNNB8+5BSlzfJxvqWdT1qm0sIy2Nvq40eMfh9olPuw+TYNOXHdNtu1NFRMdi+rXOeWR
 y95zwEMLXFAy1qCQtLYm+kdJeTvWU9jSgrfErmOPMPF+vsXKO1YawFdid7RSGLds7Vkx
 eGNw==
X-Gm-Message-State: AB4q+uGCGQ3B6EqnOVWemgs+3u/2age/kX7hzVT7yQQb46L7PGCAkHF9
 wQYae5mEfeGxnbJQr32kDQw1Y3Z1Wj1Kag+VkQSALLLuQWKzESXPLG9TCq9ZSw==
X-Gm-Gg: AZFdTZdHA9uit/Hwc1p47WGJXsx6WtzNH5nqJSy6GT/x0JjIufs7gD10DOdxwKFVki/
 E7Vy1aYpi1S37JU1NuSf4p5mIaWqPUspF8xVEjEts+c+Yh3iZhSTBz0AhG64SK1DdFSGF+rqR5B
 bcoZUrPAzJ8NbvfFoLpPzSrYpooS0g1yq8lYzV/fguPEb8rx2Y0SKHlPmGx5UjrISgJl+kK9Cb0
 y8N0aFZGrWTWlOW7wmMHwxjWmiUGRSPMHFMIoE3IrwUZJRFZcdLIG5Z0hR6OI6JTCR/CIl3EELh
 N2yQbeqaskM7BVW1W5d28x1dQQUG4WAzg7kq/Ac5iraj+k09pqFHLNqWK79Ve072AMVd2IOSz48
 iQUitRKNzBXOSAGVr8ijAsphEB22kzGINzc0jhgGx6iqRVNsLZ0N5ti8tJNLpomjkTsH0Qaz4H+
 MZ3ijQvnbpe7dU+9/sZ5BGZI8Y0HpEzAtQl8roB2j3JVcTiVqt+6iVQ3xx39N8fBgaNhA6OllI9
 s4axlptI86Q4ySgt7oRpE7ddeRk7B3FtLyLXcdXatFZ7+NjUhq2joY4J9VbWVEr8bZO0DYMdCJa
 4TzrUxzxPO/n0cGv+1w8a6X1prUphLS8/n072Gvh4zLrzDqFsfzCYrC0+Q4+B/t3y8gYeEf7DTV
 RhnJp6FAPz/XG3BM=
X-Received: by 2002:a05:620a:410b:b0:94c:a0c9:4daf with SMTP id
 af79cd13be357-94f1326b05dmr631135685a.31.1797546424663; 
 Thu, 17 Dec 2026 14:27:04 -0800 (PST)
Received: from ubuntu.localdomain ([65.95.109.35])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d82361c3csm464831585a.39.2026.12.17.14.27.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 14:27:04 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Raymond Mao <raymondmaoca@gmail.com>,
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>,
 Naveen Kumar Chaudhary <naveen.osdev@gmail.com>
Subject: [PATCH 23/25] cmd: lwip: Initialize PSA before loading a CA
 certificate
Date: Thu, 17 Dec 2026 17:24:20 -0500
Message-Id: <20261217222424.834621-24-raymondmaoca@gmail.com>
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

The cacert command can run before the first TLS connection. Set up
PSA before parsing the supplied DER data and replace the active CA
only after the new certificate has been parsed successfully.

Signed-off-by: Raymond Mao <raymondmaoca@gmail.com>
---
 cmd/lwip/wget.c | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/cmd/lwip/wget.c b/cmd/lwip/wget.c
index 531e886e986..09ab06ed65f 100644
--- a/cmd/lwip/wget.c
+++ b/cmd/lwip/wget.c
@@ -45,36 +45,35 @@ static int _set_cacert(const void *addr, size_t sz)
 	void *p;
 	int ret;
 
-	if (cacert)
-		free(cacert);
-
 	if (!addr) {
+		free(cacert);
 		cacert = NULL;
 		cacert_size = 0;
 		return CMD_RET_SUCCESS;
 	}
 
+	if (psa_crypto_init())
+		return CMD_RET_FAILURE;
+
 	p = malloc(sz);
 	if (!p)
 		return CMD_RET_FAILURE;
-	cacert = p;
-	cacert_size = sz;
-
-	memcpy(cacert, (void *)addr, sz);
+	memcpy(p, addr, sz);
 
 	mbedtls_x509_crt_init(&crt);
-	ret = mbedtls_x509_crt_parse(&crt, cacert, cacert_size);
+	ret = mbedtls_x509_crt_parse(&crt, p, sz);
 	if (ret) {
 		if (!wget_info->silent)
 			printf("Could not parse certificates (%d)\n", ret);
 		mbedtls_x509_crt_free(&crt);
-		free(cacert);
-		cacert = NULL;
-		cacert_size = 0;
+		free(p);
 		return CMD_RET_FAILURE;
 	}
 
 	mbedtls_x509_crt_free(&crt);
+	free(cacert);
+	cacert = p;
+	cacert_size = sz;
 
 #if CONFIG_IS_ENABLED(WGET_BUILTIN_CACERT)
 	cacert_initialized = true;
-- 
2.25.1

