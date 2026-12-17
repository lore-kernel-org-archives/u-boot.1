Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DC8606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c6i3FuHo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kJsYAFpc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72B3182204;
	Thu, 17 Dec 2026 12:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Oe8j2OIlLY16; Thu, 17 Dec 2026 12:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B3ABA821B7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510527;
	b=eXSwgID7jnrHVdXvTV7cn+TU2CnXmnTvpAQb0MH4TGtutkhW0/Cki7thHkXXM9zmrxO8
	 FSr7mRuTcCHF0bCj21kjy1vlyfOkJ/nkSQOWViXk7RfiDfOHKIuBNsbohvHE+7JK/ZnEr
	 IzBLG/MeTEKx+QjTGTK18y+yBkN76QvPyzDryXLHXVWBmDT0+0JNPvhMkPWYoaVikmZBo
	 gBeB/jglk5S+qC87ytUq1gEReqqHlW8WsKbLji+p7G7SfZ9xqP/btAh3bQo0wHYOBUyft
	 Q9Qfok1hlQUfqzxavOP424K1VaCPxlmpiWABYf7Dqv4h6La9wyoO8L7al27aqaWs0cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MESs97t4IiV0TIxxyENpMKZFpV/JQhHWhkUlFfl29yU=;
	b=fI3GNOZnZzaOGpUnmVTqxP6suYgTa0vwZkrVCFvgOux5A7CvgYW9SQAzcU5L4YeFNCD2
	 /cYY9WVJ+47o+LdJClJ52yVij9y8vnvjT19ZQgfF+3WjeBIvdPjonhZ7QNN9wM7r6y6Eb
	 dGCiBDhE3zu+lpklSeTMKQZVlS3iPQleBR7SvfaqBi8yoytdtra+aHhWCTROFNREWtQqa
	 H5MMYv604B9F9eYycLLRcbFcH18RUF9jORet85aqlyXRarf/YUdSfHEoCl/TurOTDPZpr
	 FYVBWOiMdwhfnS/AlW+lK4qfJTAhpNZT+g2swDjha7xUJgyO5xjrNYKqU4Kdpm407Kw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510527;
	bh=MESs97t4IiV0TIxxyENpMKZFpV/JQhHWhkUlFfl29yU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c6i3FuHo8hCzp/C6nDgL80s+ZKprIfPHUAJaoKN9FMkMK2YTj6Jw4YteD6jyAu7JN
	 0QPgB1rIrvy5hNyt6yvuWSSvhBpVpAu8Bc7Ad99ENwbNPMyluTm2hLbOnMcf1JLyL+
	 Ovm8dr/sSH2wmiTFQIjoaP4Zj/BVFwz9rHn5ekmkoLxMoRlHXhBN8MADPmYJ+taah1
	 CdF6qIWojxOUVHX26VUCBI1eZ7pdIdvtX3GnnsDA2yDqIVXodlAsT/jREkwF/OJtbi
	 XlKX5PeGkC/B5FoEM5LTaSwjTTdcyvXPsJkuuqdUvGxM+n6Ili8elWvaSrze4y9nyA
	 QTEsMD9kzFXWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3ABA821B7;
	Thu, 17 Dec 2026 12:28:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 47F2575E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2E5CA40C65
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5Mt4hoyLruo for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4144E40C05
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42f; helo=mail-wr1-x42f.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=kJsYAFpc
Received: from mail-wr1-x42f.google.com (mail-wr1-x42f.google.com
 [IPv6:2a00:1450:4864:20::42f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4144E40C05
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:44 +0000 (UTC)
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-491971ac844so537861f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510523; x=1798115323;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MESs97t4IiV0TIxxyENpMKZFpV/JQhHWhkUlFfl29yU=;
 b=kJsYAFpcwWkQz34UU7nwgXYVWQOUUjzV5JVRMn636H6FE04Vvr8cnZ2Np8xlEOot/4
 iQXnPDer5tQSExAJ2uVoANVJ8xZPsd5AVRY5nvXuG64otvnp/93Uh3Gb9yM8C54/q9Pc
 xov88CAITr9XUj4Ph+450ai57wrqJkNalL72P0oMHeolzjgptzNrF2/2puzYFpmgi0xj
 fnC6ngGtz2eOyty3FmXOGT788lga/iPTNFt0PEaueDw0Gn/PruJwLypTfstHeyk2KCmy
 DMOq49oCcbDNW2aIY0c9HXltGNjdkCOvetvo35rBv7+U50wJsJIl7PB4Rhr1Of/yo8Gi
 jWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510523; x=1798115323;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MESs97t4IiV0TIxxyENpMKZFpV/JQhHWhkUlFfl29yU=;
 b=R/vQzZfpY2sRVUd4ttQFOhgP2HQGQa64REyeo7dBimHWdah+Ij8Rrl0DqeSrH15E9J
 pOhSFixbBVg1B07wRziNqZM2mNpDn4US3eJWHf4WqNuGXG4mVtJUpLUjFKlMuqYkEIPX
 vlWj8ZcH2DMv5c3SnWpcASsTeMa29uc9tTkKyEgJ1WwnzcqEw7OjoamR54L6PNX4MPMw
 udWIqr0biGs+8M4Cj+4y9AxdEHqBiAEr9WeEm+rFaRevDNVwDKboDrU2x0xF1HMl2oiB
 YljCrNlxx08ESTBkSwDanzBlfjUdPAUSG75Oi4GiF/HRnR9m4dJFsy5TPylmAgn9NlKz
 hr2w==
X-Forwarded-Encrypted: i=1;
 AL+hErGqxUnTPt1a1Yvk3pxQssOdwP0kV5vi1roa+bOveiiJNFNoX+X4rqIKwmgwDAURgZbQBBIZpUY=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uEkuh+h503/8aIcpwqS0tPInXEuOg6+NduJknbBZJu5tfWXWuVI
 OY+qwGZ+V2NSu42mAXFqZzSa/giG5qoT+bSJW2PF3R+5Mq09pmRq3n3lxNtRp5MDptc=
X-Gm-Gg: AZFdTZdu4cSPkmPXGiJokDhbqFM+xM8iWDLFO1qbGmXmyvrK44One7kcn8eVvi6t8kN
 DEV8HVgaZiOyX5ZxcwmBdl74n3v/hZGmeJ92WVAuqhwwoVaIDpD9LGvqqxoU6Y5aJAvJPS/51AL
 i1JyTgXgxx+FSwnJJOgc7nMCD6AdOd7R5GcCv58HfQRXX+W65UZNQF4TwuDPaIm1MPLzaGZQoxg
 uQPhiolM6DRfEn55fwYNvxa2hQWwhWisaBYnyb32D/DZVinCFersXO1kvqXU4VU8WWdGtVNBWmy
 egWPu5FhC7QzPx95L2a3mo6jcM915lhI6Vr6wOFovbA2L0CEzRSUdEscdnBWv4orAWLIp/Mvx8I
 fv91jdd0jOMY7FxXgU8ivq7fPJsWIBcCQy6Ob5WhomdD6ZmH2cOgvBKILZ50LYTGfXMLkiIZmLB
 wY8FGZTd0t2V262GO6vZwyvrQTcZnDxTUSpPNx2W5kmk+7k982l559P+YgtwdWrdSBYXd8DTMvk
 1YP77ROQnvF6kXMTssNpzY556O2/GipgvyGM7kag1N0NcnghPC8fKTiJZbuq5X0m99W3QEfYqVk
 OdhlD4rfpCn3kxgN1s+ZL0texeQJXIA8ATAYn9bfBgTNs4MYu7uz0u8zhkUGdEWZmSBy8dGQ5h4
 hdgdp2G8Ntu8VjYVqe+APKzOnPya9YQuk3q318SA1m0qwA+w8T0jdJuxF59walPZWu39baCboi1
 S4ZUTXWfr+1FMpzeFRYXXdvDt4BfNmNR6TEyuIeH8HckSijNi4ikAT+JKAzlgSeH9zZ3Ashh23z
 KK+59RULtFtJ+tJTe/co/3rcpkqTh0wQjOx94/cQyrYDOIizI+NV8JDmTAeXfzAllZEBYRlvAU0
 +9zL2VMvXsQMNtJD6jkqCnK2LBIrKvrK8b1WwRR2cM7HoH75SYwvlSIvsYuwtuBjmRgnUsPEPTV
 X0fjzTzE67dnjB15ALq3Ppx6wP1P+c3rHsfB5ReaLRRevFGQoCoxvU2AAdi0OkKaOY6CzODtbHc
 t/T3WVzmzn3w==
X-Received: by 2002:a5d:584e:0:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4ec2001b14dmr3140461f8f.35.1797510522755; 
 Thu, 17 Dec 2026 04:28:42 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:42 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ana Bobillo <anabobillo3@gmail.com>,
	u-boot@lists.u-boot-project.org
Subject: [PATCH v4 12/15] efi_loader: check certificate lengths in
 efi_image_authenticate()
Date: Thu, 17 Dec 2026 14:27:07 +0200
Message-ID: <20261217122750.2860410-13-ilias.apalodimas@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
References: <20261217122750.2860410-1-ilias.apalodimas@linaro.org>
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ana Bobillo <anabobillo3@gmail.com>

efi_image_authenticate() walks the certificate table of an image by
dwLength, rounded up to a multiple of 8, without checking it against
the table:

- a certificate no longer than its header is skipped, but a dwLength
  of 0, or one that wraps around to 0 when rounded up, does not
  advance the walk, so U-Boot hangs on such an image;
- a dwLength larger than the rest of the table makes
  pkcs7_parse_message() read past the end of the table and of the
  image.

Turn the check that skipped a certificate no longer than its header
into one that rejects the image when a certificate is no longer than
its header or longer than the rest of the table. EDK2's
DxeImageVerificationLib also rejects an image whose certificate table
holds a certificate shorter than its header or longer than the rest of
the table.

Fixes: 4540dabdcaca ("efi_loader: image_loader: support image authentication")
Fixes: 1a44b7059c18 ("efi_loader: image_loader: add a check against certificate type of authenticode")
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
---
 lib/efi_loader/efi_image_loader.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index eb6cc3d4e3e5..69d4ee34aee4 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -816,14 +816,26 @@ static bool efi_image_authenticate(void *efi, size_t efi_size)
 	for (wincert = wincerts, wincerts_end = (u8 *)wincerts + wincerts_len;
 	     (u8 *)wincert < wincerts_end;
 	     wincert = (WIN_CERTIFICATE *)
-			((u8 *)wincert + ALIGN(wincert->dwLength, 8))) {
-		if ((u8 *)wincert + sizeof(*wincert) >= wincerts_end)
+			((u8 *)wincert + ALIGN((size_t)wincert->dwLength, 8))) {
+		size_t remaining = wincerts_end - (u8 *)wincert;
+
+		if (sizeof(*wincert) >= remaining)
 			break;
 
-		if (wincert->dwLength <= sizeof(*wincert)) {
-			log_debug("dwLength too small: %u < %zu\n",
-				  wincert->dwLength, sizeof(*wincert));
-			continue;
+		/*
+		 * dwLength includes the WIN_CERTIFICATE header. A certificate
+		 * must hold a signature after its header and end within the
+		 * certificate table. Reject an image with a corrupted
+		 * certificate table: a dwLength of 0 would not advance the
+		 * walk, and one past the end of the table would make the
+		 * signature run past it.
+		 */
+		if (wincert->dwLength <= sizeof(*wincert) ||
+		    wincert->dwLength > remaining) {
+			EFI_PRINT("Invalid certificate length: %u\n",
+				  wincert->dwLength);
+			ret = false;
+			goto out;
 		}
 
 		log_debug("WIN_CERTIFICATE_TYPE: 0x%x\n",
-- 
2.53.0

