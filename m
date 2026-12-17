Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC12606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 12:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=WV4e8Ko9;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VAnpfLv2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0D2E2821AA;
	Thu, 17 Dec 2026 12:28:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iIPnOHi3Lw2N; Thu, 17 Dec 2026 12:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49DC2821B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797510507;
	b=atGqZWS33Sb3RVLr39HNagIddzd1gyGNVveZ2mnHTU5SOCIPxsvEilDriBtAOUIXdFQK
	 2rvXfyrrBX3qH7mlsvX5iapPck0GyUXD3U6u0j8XVPRzQ0JgPpmQcwDncoUKV+nSbqRPi
	 6n+ipFy1cxk+9cAaQp0FXVx8rLkxc72WeW34J1hgQyP3Hklsequ++nbFcYhrpJUI+aK8R
	 SBJKcIT8u2Zh20g4VMkd25uq2voJEgiJX61OquglIXjKoPkx6Tj2Xa/nsSdsc8jQD8IZt
	 9CNEg57JQHkETZbCjBwyBfUyGkoN9t230HukeaB1DFkfzqzwwbZ7DFIhstsd06qTAnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797510507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=lBIY0GGNAWAaWRI1yhEUR9ZMf4NoUq/BfXPEh0FF9+0=;
	b=iBVFrF6MX3Hs/baFUxaAE070IkCwx/OU05sbANMYocJO0T8CzcbEBKz0iN1n+z6Kgacs
	 CdImVslhyzp7+5PzlfMle9fVXIqCQfX2alF3JJp5+ptoxfJRcfpUtdgKEibOxrDZS3eI4
	 NrjDgfD5c+GIqEx++alOxctE2ljJ6BuN82Xvvn0kTktApMQU7tfCMImh8FXeWDogsQkXI
	 4XeAp7KEJtAEZvFY7ulmEA/tVYHXCajGs3KUb5XmavBmPLDngmupO5XAHdBq30jitwboP
	 ilDXsWwRLBVnSZVcwj9aWrQJaKJIlkMOI+mibRyCfdzj2LOEeNCU1rQSmuGw2nsHBlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797510507;
	bh=lBIY0GGNAWAaWRI1yhEUR9ZMf4NoUq/BfXPEh0FF9+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WV4e8Ko9CDek+KbBzDVaaY9Wr2Ip661kxz/2hJuLXqpF2y/IRtkEBt2y3ztwHU0DR
	 SoX8T/drmG+Loz2sPev9yVeZUzZDghhg1ZJb8eW9U7Nq4w/voxmRfwZx2uki7D1hq6
	 +GIEB5vQVE4fQRPqQog4v2FZWNe63ecLsE5Tp2hF8bzUUfL5Bf8w0xLwKCO6uRaRIh
	 9YaPtumZIwv1Bc3lcUIN8uNWIXjl62kyPhuM7Uhn9Lef8ZgMJb3Hyz7y/tx4yCwoMv
	 UFqh/sXOMDTR35j7krDKi6ZJvJo6t5fEUlz04jNI9DoHEY9tRl00W2OdsYsaFCIZwa
	 1PvkxYOroxrXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49DC2821B9;
	Thu, 17 Dec 2026 12:28:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 42EAE75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 11EF260F28
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nxvnMw2N_Ud1 for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:28:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C32406068F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42b; helo=mail-wr1-x42b.google.com;
 envelope-from=ilias.apalodimas@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=VAnpfLv2
Received: from mail-wr1-x42b.google.com (mail-wr1-x42b.google.com
 [IPv6:2a00:1450:4864:20::42b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C32406068F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:28:24 +0000 (UTC)
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4ec860521d9so352264f8f.3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 04:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797510502; x=1798115302;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lBIY0GGNAWAaWRI1yhEUR9ZMf4NoUq/BfXPEh0FF9+0=;
 b=VAnpfLv2rnIIZurkt+9ctIB6980EuYUgSx12Zm7NjLyIUZfJHg4RUCcXnSeNzwSipz
 eqs7aGC+Sf2IMeizx6i0eUo1R9AiTV2JO7dhA+MhMXKmi8/9FhA7Ue0SlZrKsXm4zgQn
 d5JpxljnwFJqNflbzy8HbP8jjppuRvTRkNTc+C7xPQCf6kRdgPU8zBU0ZsaqZyBHB2CQ
 o/rK5cyAc9tgGHGjGR5ElwIoe/un+xmku+H2B5XnLAGNjpEnh9rlV1dIkHUEY0EGu35Y
 v2bpZnRKu4ZDoYuwW4mbM2RX9QUsHh+ylRzD+3novtHuomHSK0Q0AlKey7H/CeVjZZ4X
 5fgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797510502; x=1798115302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lBIY0GGNAWAaWRI1yhEUR9ZMf4NoUq/BfXPEh0FF9+0=;
 b=gmLVVA+A7MCY21T9sS2g27yIg1ZQdVE/ymOFGkL+UKx6FS7shhioro3zTJePZOGb59
 fPNKvBRjSdb9uGhjvvSBxsk9GoGwKSaXp1cJ64aqLXh34g4YYyCITlFfpaTI+xfpMPhD
 mNGJAoKW1OmUjvVi/P2zoiMmLj/BRa2cVABn/n18xwP3l/ehevhefJUWv5d8gomCJ+2X
 Bxu1da7BX5zL9dbx4CsY+rqOhflu6ByuAdblgBDm/zYJySps4/+Il7BIXENMqDC2PMzf
 NmZseiTVisViEBlvoQggBA/5PVFqIj0RCQkrVsIXYLsISWrEnvjAlupxwJDL+xCk1n25
 BW7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE7zND2PNlQ4hhiNIGM1UJjctoLOOB7ayz0Wfuw26YwGSsV219Al8A2x9zler9hTOcAjt+O+fM=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFgKQid+fOnHu+LLS/aZZD9zp13+sfvhBbQuKGW7hXua+v3TFSX
 eC+iqSvpWtQn1q5QUYp6iCmckfD9wixoHnZdzijX/wx9jdyyfyaLdckT/cb0gf3ICJo=
X-Gm-Gg: AZFdTZdPqpEGEGg2u3CaTCxO9eZahig05iPxp2uDCqc701z6ATeEanZD7zynqnHVuIb
 kjsL45K2JVfCzhMsw0U+ZW+Iw1Angqf/D2XgTSyVht/pPyouTRy9kgRZpGjcNxDXW7ku/f3k86Q
 poSIz1LL3Bl7xJHbfpviwcNCo3Nfe8qRVAD8Rs8fiO7TUyM/+OIp9Vama8HpSNqljfE1mpjUoig
 Goax8YZ9rqn0lbN1EewiHMFQXUPL9gZBYLrwMDHazOQ9L5nRC/H87ZSbXUhPUa/0l+DQL7NfWnW
 URzsUw/r/tVIF/Tgz4O8JR+3d30FNcDFhIrDwAgEjxZ+oI6OAUBeHqm0xbCams8z2kCVaTSvq8Y
 kCOcyu8qo4bqbn0GG4CflpGojThLS69xNlvfi9HZYy8CfUzWU7wd8n8kjFuy8fiDtKK6uCzyqXy
 OP5ibc+aFxZfR3Nn3YS03cbolZLcYQ6w1TELdsuRZ1z7r1aKFl9IqdI6L89LcHwUeddGYSDQBTC
 R+rYGZ7hp8yfenDBLt5iaxC4bBwV++M10D6iqy/eX5zqvWEEPfCBej60boqjKHC0M2mBAbXPBDZ
 XIYOxpVB0kQwSm0nRx/RiOdW85Xu9j/3f80F/aLEdphbyYyCFby6Ak5KZ22O263oAJmx24/5wYE
 BsXCbKRQbj5RLUOk6xRCeP0UE8wT1WBM6cwsb3T08o4qrjSuqtKUxSi2D/NXv0vSOxmdaG5JnEj
 JTMM+AYtXcA5K8Dw2O9lzyy5BZpPhN5T2hguOkbCrswjLgVPWVJxefJnFC7WTaR8OsetKXrTlmH
 1sNcpCpkrPC+HYLb2ww3xc5Wemosk6aC0onrBnEFstZ5pUHSbngt2Ajo1mQ3WluTAgUE41oCf5z
 SmFaPhkbRdhFWaOJr6zvOdesDpQOUWzgFaV22lHNEezcijttqw7V+ySlYZ19v64svR7A8YMR+K1
 xXBqXF0G4aKJilgE1dSWyMO5B3lS3pDXDB+6OGuYWA2HCR593KBvpxctlnh+SR897+feKx+UzqX
 DUn4iXhCG2+dRItIInMcZst2qoA+vxgvYj
X-Received: by 2002:a05:6000:604:b0:48c:67d6:a87a with SMTP id
 ffacd0b85a97d-4ec1ecd5741mr3039667f8f.32.1797510502475; 
 Thu, 17 Dec 2026 04:28:22 -0800 (PST)
Received: from hades ([94.131.143.12]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecb42d4653sm1181456f8f.50.2026.12.17.04.28.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 04:28:22 -0800 (PST)
From: Ilias Apalodimas <ilias.apalodimas@linaro.org>
To: trini@konsulko.com,
	heinrich.schuchardt@canonical.com
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ana Bobillo <anabobillo3@gmail.com>, u-boot@lists.u-boot-project.org
Subject: [PATCH v4 06/15] efi_loader: check the PE certificate table without
 wrapping around
Date: Thu, 17 Dec 2026 14:27:01 +0200
Message-ID: <20261217122750.2860410-7-ilias.apalodimas@linaro.org>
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

efi_image_parse() checks the end of the certificate table as
authoff + authsz, a sum of two u32 that wraps around at 4 GiB. A large
offset therefore passes the check and the returned WIN_CERTIFICATE lies
outside the image. Also he minimum size is checked against sizeof(*auth),
This makes not difference on 64bit architectures is smaller on 32bit
systems.

Check the certificate table with pe_range_ok(), together with the other
headers and before any region is allocated and check its size against
sizeof(**auth).

Fixes: 4540dabdcaca ("efi_loader: image_loader: support image authentication")
Co-developed-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ana Bobillo <anabobillo3@gmail.com>
Signed-off-by: Ilias Apalodimas <ilias.apalodimas@linaro.org>
---
 lib/efi_loader/efi_image_loader.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/lib/efi_loader/efi_image_loader.c b/lib/efi_loader/efi_image_loader.c
index 7b847aca866d..520a0a23017b 100644
--- a/lib/efi_loader/efi_image_loader.c
+++ b/lib/efi_loader/efi_image_loader.c
@@ -498,7 +498,8 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 	 * The optional header must hold exactly the data directories it
 	 * declares, at most 16, as EDK2 and shim require. The section table
 	 * follows the optional header; it and the whole header area
-	 * (SizeOfHeaders) must lie within the image.
+	 * (SizeOfHeaders) must lie within the image, as must the certificate
+	 * table.
 	 */
 	num_sections = nt->FileHeader.NumberOfSections;
 	sections_off = opt_off + opt_size;
@@ -511,6 +512,10 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 		EFI_PRINT("Invalid PE headers\n");
 		return false;
 	}
+	if (authsz && !pe_range_ok(len, authoff, authsz)) {
+		EFI_PRINT("Size for auth too large: %u\n", authsz);
+		return false;
+	}
 
 	/* PECOFF requires the file alignment to be a power of two */
 	if (!is_power_of_2(align)) {
@@ -594,14 +599,9 @@ bool efi_image_parse(void *efi, size_t len, struct efi_image_regions **regp,
 
 	/* Return Certificates Table */
 	if (authsz) {
-		if (len < authoff + authsz) {
-			EFI_PRINT("Size for auth too large: %u >= %zu\n",
-				  authsz, len - authoff);
-			goto err;
-		}
-		if (authsz < sizeof(*auth)) {
+		if (authsz < sizeof(**auth)) {
 			EFI_PRINT("Size for auth too small: %u < %zu\n",
-				  authsz, sizeof(*auth));
+				  authsz, sizeof(**auth));
 			goto err;
 		}
 		*auth = efi + authoff;
-- 
2.53.0

