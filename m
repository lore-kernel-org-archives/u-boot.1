Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D02BE606A31A
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 22:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cA72LM1l;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOPlRebY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3A1540CEF;
	Wed,  9 Dec 2026 22:39:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jcrXl6_etMGT; Wed,  9 Dec 2026 22:39:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A21A940CE7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796855967;
	b=YNwEpxwV+zmxFHhVHll0ay9mTns41xbaMr7h5cM+sm+lseL85Rfpbi1s8LnJTUsSGcbd
	 VFEmInoMAOyJKy9xf/rRuB2xSw9JWT7ObQd63y3PMUp6c5rG0hguNu3jsEHW3W6CZCaAL
	 f9KcVx+/SmDrmEZZok5k+Vkiufv2YVOwfOSKfNUcbKbYDiXt4yfTjQXNoygsAUnGrHH3z
	 lVBCGAi4K6lJt1R2BvVO6cCHn7tnLTUZzPDmRJXS0o1RJcL3YocsCKBW73a6dk6Cr1kwk
	 X1Wx4EtHTsVwP5ozeDxrgOWzkEWtWD1Hoh9DqdRnBHqchsmJb76+edBNjWObGyThqrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796855967;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=E4UlE2ER7EaaqV4jI5dnm3y+OJVxvzIpMtCzLtJhqFk=;
	b=l4csur59OEX/YVIzoUGrkxOWUk6izD1dRD8EFn9aqEWt7l2E+ZrlGXHO5YWOd48LvtXz
	 GsGeAKc0F8duJBF/VR35l+D+DgmAmXolJfDwVuFQWUQbbTISPzr8ZEfBHOkuE/KAFZaFl
	 YWbqdiQ5vK9K5raFQCTJxdLMtALpzu7hfR6UC278AO55hDwU3S346hChgKVhHzkwpXj6e
	 mbaiU8IujAx4rHZJXS2KrpxgnS2Kp5CGe7EvphmGMv3Lz3eC+MkszZiEJICZL+m/a6b8M
	 d+pIfLcoxtU2kw971sPGAAGw2D2tA36+Ue/U6K1E7jdYDplKECShofzRXcWo/3H41Gw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796855967;
	bh=E4UlE2ER7EaaqV4jI5dnm3y+OJVxvzIpMtCzLtJhqFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cA72LM1lgC4snRBH59pncEbA89+RpKNjgxdV2YMeIkCPcxPCPxGj37IPLEpHT/Kt5
	 VkL0vy8rw5THr5c/l3jPHOvPdPHpaigcsEnCI3BE5LOHOAfnv6zuIf7qwd5Bd+oC2F
	 GwVRlqbBcJuAHSq3HJxSpxukcGjOAzTjkIhxe0BovspYdld0BErkAtr8yzz+p7ds3U
	 9RhfmTJ8E4cpi6RcINcwQM7/oCYuR2ZIRy9jjl++qKhg0ORF/OMa8MJqQPLmQyfWGW
	 YYRGgSnpRjSdunWEGnzDGUe7XSgZY2aMwa7g6/CjDobqQIzKeDfrxLJ2+zcTdOFES5
	 ywtCO4DABaTdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A21A940CE7;
	Wed,  9 Dec 2026 22:39:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id EBD54426
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D20A160AF6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q0n6Tb9yOLCH for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 22:39:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7B0E60ADA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WOPlRebY
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7B0E60ADA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 22:39:22 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc0b273d2dso10904415e9.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 14:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796855960; x=1797460760;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E4UlE2ER7EaaqV4jI5dnm3y+OJVxvzIpMtCzLtJhqFk=;
 b=WOPlRebYJjrNHnmXCmz6pgtUqms2wRPYCxrj0XL1e0buEIGdfgUPTh0rAk5RWYVqtP
 5c+l2EadHQonHn7Y7JUCVJzfVsHS4iMvU1c4LEsMHzWqSOj6rCbBZ4JWXoDnXNCCAlai
 aXo6sR7gOWKlLS01ddRHKt6tydruBWZVW/OvIfQz3gQk1AsctIYTL7/dMgkKla6OZoi2
 M/ixIcU9uB5qrAROZaCF2/gLeq3Sfw0oEQqbq5k887lWi6GfQH6mEW/w2/GpC00Fdy9T
 IgX8aAaVLExbpjvDRJxq6teY0AWTZysrbD3s38UBrjEfmR0OTqNxy6flzmzRZ3vX+p7X
 ilrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796855960; x=1797460760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E4UlE2ER7EaaqV4jI5dnm3y+OJVxvzIpMtCzLtJhqFk=;
 b=H/uUDgruc3hMHuasYbsFaa0oFsbAA6GdZuBTqqYQly+mFDq87CbNEOu+LAy+uO1Z+r
 rs/tc6JgnwhkPxzEiRXWfZ/ODb1K3NCt2cGZ37OgRqpxZ70MdoFFTXfZrn9JuH3pPsbr
 lMzoSn258WauHDpNkknCRxmU8nEZSmcyXW1hmDmQS2D5QIupwy/X8wxa5TMh3B2omSQ4
 BWI/nBOtOxmGURJdYNHHQvf6MB7McAcR6fMXUfjWVzQsAk9TpLR5MxmMeQ0qCNzIJ11t
 EGD8YfQJ11lut13ToWwM58SNuflDP+pjtmcs726uf1MLe7Eb8224/HEk8I0T+4xmEu3t
 u7nA==
X-Forwarded-Encrypted: i=1;
 AL+hErFSdg3pBoz+4dEXdsjqjtCQnR/YyuPS/tUqN9L0/TYd9Ag8ty6Q9cHTVEUaGjWGzezcBg6L3aU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+O3ycoC7eRD73ZuCeoHsqBtirDo6i1n62q7pi167B5vfbxruiV
 n9+Cxvj66zcG9KBRJb2aqunz1reUdAftSIXKmZFnVMaYYk/epoMlPCNy
X-Gm-Gg: AZFdTZcYv37O/9mYfmw6ZfdNl3/2gciCLGBzOtjf7MW8iXQ5kocsh6ARRM5Ddj425R9
 Cs4/p112szjQNGo3zSBJAj0R+n8TsJKEccEeUme4sdRgLHxKVJk6cGDz0x8RZ7TVp0jTZbsTqHG
 aWI2yXEAGXlV1wJda0WzugiFg9bqK5S3Gq0/3TvtglBqI/HcWdOPmXi7yPiyp9Xq54fhIRFYDdd
 EWaMNaoGktBC6ZwPSMwdzHcsVL41JwCJBNYUmW3Zu7537RediHEtNdpD5wbSPyUwPpHEFzC7l75
 L83LPka43wVZbZrcWK3FXRLArrelG8pnuGVCuBWWuxyKaQP8tUlGIZ0UEoF4xPSarym3OBEt5we
 fYNcDOY2aAyj1zXXLNhdWuKJ4TPfQ2xxyf3QqDbXCre5tFJt8FZs9WhARWGKyboSe2lfAUreGvN
 9+yR6NsyxE/AeSFV8yWklUR/PYkbyTf4UVjdJsKqQ9A6R/P96KNX6xgVohUUDaILbXuNXkyuFmi
 mXVvyhJOE9JQv2W13bdMsHRMoM74MDsoefop50aSzdKfVOpc3UYnWWZN62FK1+4oWsgsi8le8pp
 kqfeBfpJe2oN8pnULI/dKn9/XgyM9v2xek0rHg+KBlQJO7X2HXlg0RZ7PjzZD3QyXGZtxF2Jbrl
 2itcPz4I2PayEtZFNkTAi1ZIDpHmyVvK2twcZ5JjAUh9W
X-Received: by 2002:a05:600c:19d0:b0:4a2:1612:6367 with SMTP id
 5b1f17b1804b1-4bc0ed484c6mr71726745e9.15.1796855960456; 
 Wed, 09 Dec 2026 14:39:20 -0800 (PST)
Received: from localhost.localdomain ([196.150.128.42])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1ad3975asm7510175e9.3.2026.12.09.14.39.19
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 09 Dec 2026 14:39:20 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Joao Marcos Costa <joaomarcos.costa@bootlin.com>,
 Richard Genoud <richard.genoud@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Tom Rini <trini@konsulko.com>,
 u-boot@lists.u-boot-project.org
Subject: [PATCH v2 1/2] fs/squashfs: Pass the masked fragment size to the
 decompressor
Date: Thu, 10 Dec 2026 00:39:14 +0200
Message-ID: <20261209223915.33811-2-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
References: <20261209223915.33811-1-pepe.schlehofer@gmail.com>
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

A fragment table entry keeps the on-disk size of the fragment block in
bits 0 to 23 and the uncompressed flag in bit 24. sqfs_read_nest() reads
the block from disk with the size masked by SQFS_BLOCK_SIZE(), but for
a compressed block it passes the raw value to sqfs_decompress(). Bits
25 to 31 are never checked, so with a crafted image the decompressor
can read past the end of the buffer.

Pass table_size instead, as the data block path already does.

Fixes: c51006130370 ("fs/squashfs: new filesystem")
Reported-by: Richard Genoud <richard.genoud@bootlin.com>
Closes: https://lore.kernel.org/u-boot/86caa27e-68c0-4432-a232-e017367650b9@bootlin.com/
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Changes in v2:
- New patch

 fs/squashfs/sqfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/squashfs/sqfs.c b/fs/squashfs/sqfs.c
index 2092e3c1c71..930f15ef0c2 100644
--- a/fs/squashfs/sqfs.c
+++ b/fs/squashfs/sqfs.c
@@ -1714,7 +1714,7 @@ static int sqfs_read_nest(const char *filename, void *buf, loff_t offset,
 
 		ret = sqfs_decompress(&ctxt, fragment_block, &dest_len,
 				      (void *)fragment  + table_offset,
-				      frag_entry.size);
+				      table_size);
 		if (ret) {
 			free(fragment_block);
 			goto out;
-- 
2.54.0 (Apple Git-157)

