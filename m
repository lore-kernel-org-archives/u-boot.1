Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B189606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 20:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=dLAXCI5k;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBcdlafW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5B5F40BA1;
	Wed, 23 Dec 2026 20:14:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ayr36o354GEN; Wed, 23 Dec 2026 20:14:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BCBC04056B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798056867;
	b=kG5krYifcYVrt0jQik5nJSKXkDAvjqADgGMINj+updoBX3FWWEHJ3nSiQBtkVFj425Rj
	 SjnNlX6bVNiyZWeK4oOGbAUNTCDuEQuzcY5iiN0rNQl9MIEzdIJi+wyJPtuUazWybHjSy
	 6WAk/TQf+4jvhBZ93GEiqAoFnAZII21zAx4hhe3oVEVgdGtDGNzxBqq+qBBQyfr2YHQTJ
	 hHJEpSe3Y7GywaIksw/7GZrJvQWr7Ayz67DooqkICpThqjv+Zl7ehiXRQdStip+XGOKv8
	 CWhRB8wZYkr4y7KuDUkqFVNzXpsQ1G9qWjSVOAWXp/gT4eOP6nZSLVqvtzmdRrLyrXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798056867;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0qfxhBkfW2oOUseAYxG5mogMyUtV0itHvJ16VpNdtWo=;
	b=QKBmMu2JLeIaLIsoddF9hS0HKl+MRlgZ4zdVURkYghde133NgKUZIj4LKwUEnrpVKZTD
	 898ks5G3kWUg+DvoGel8RGKDyCZUeZoUyABZHopduXeaDDMqDbSVedwhDUN8nAlFucQGG
	 S9MkDweKbV3Z2LSrKSumINFdrz0OgERwSuQlX1+uSzPgDPgKWmyAlA0RpgQmCDOyYc4+7
	 o5PBS5/jP8BcAgZo3rNkkhTBRaMsHQozbMfBkY9R8Q509cB49nF28+pvB8UY0X0mexrQZ
	 KCfXNvyC4fSVsqL2AcbSdjJ9bCSEzQq51wD2cUHxgWZOQDu+QosXuzA9vW7G8gTlGiQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798056867;
	bh=0qfxhBkfW2oOUseAYxG5mogMyUtV0itHvJ16VpNdtWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=dLAXCI5kYoXKLDJlEmf+sDC9obl1qAKxfcpPehcwQOZkJG5gvCltOs2k3tlo4YT9c
	 X/UM+ARIOEsJ41MHbdkLGye4Td133XZrJoX7ScobSa93Iat8SmMVq1a6zw0YBuXG2G
	 D5NXk30IL+RZ8KZZzSiK3DTYMuWUyfdLXoaBt26c36Z6B8CpGXsKOyFvXzVHHiJWsl
	 30NSo228W/hDtRlUEO+aTGsW3pkUJhOld0+m4OjbQiDCvrqBggNl9S+WMYYDaWd6Ov
	 9O0Yu7OgQ2Tr7wYT/Wqq5HXKtzbtD09jWkrbbTUtEcGzyVu4STbqDE5RZkLUxreyNv
	 +HJoTdKyBt3qA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BCBC04056B;
	Wed, 23 Dec 2026 20:14:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 735A91A6
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 55C88403FD
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 88sM0Z0bVKoC for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 72A8D40149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+jerome.berclaz.proton.me@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FBcdlafW
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 72A8D40149
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 19:56:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8285F40382;
 Wed, 23 Dec 2026 19:56:43 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B7EEF1F000DC;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798055803;
 bh=0qfxhBkfW2oOUseAYxG5mogMyUtV0itHvJ16VpNdtWo=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=FBcdlafWvw+a53p2iW2iAu6pCwihsLgFf1Kl4cEmqBVR15CNwrAlPzFMCPMaiLpVH
 61MhhbmnoKd0uc4+Y5BFWAqfgMtbADA1kGvONdMywhjF3FVX5vZMaOhl5efsEyDKlr
 0hHO9JOxYJJ8UEAkcDdjweRZJggVeafPl1z33htIJd4gr8lJxrplWJEf8PxQ3YAc6T
 Zkedj+oTIMY20P/j3TTj5unTiNZsDfAI6IHyxr4Jf+L9uPfBtYK6+k5Cc2rQZQOamT
 cqWZr40U2MMfDhgKbG6K8DMzN/0M63lO6RPBeOGDYAB2wkDHjQ7GSqsNVzGw0HwS+d
 Q6m2R60iX6rjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 40CA857132;
 Wed, 23 Dec 2026 19:56:42 +0000 (UTC)
From: Jerome Berclaz via B4 Relay <devnull+jerome.berclaz.proton.me@kernel.org>
Date: Wed, 23 Dec 2026 11:55:35 -0800
Subject: [PATCH 3/8] ARM: tegra: warmboot: encrypt the header fields and
 the copied code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-tegra-lp0-v1-3-635d7889fcad@proton.me>
References: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
In-Reply-To: <20261223-tegra-lp0-v1-0-635d7889fcad@proton.me>
To: u-boot@lists.u-boot-project.org, Ion Agorria <ion@agorria.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Thierry Reding <treding@nvidia.com>, Svyatoslav Ryhel <clamor95@gmail.com>, 
 =?utf-8?q?Jonas_Schw=C3=B6bel?= <jonasschwoebel@yahoo.de>, 
 Peter Geis <pgwipeout@gmail.com>, Jerome Berclaz <jerome.berclaz@proton.me>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3137;
 i=jerome.berclaz@proton.me; s=2026-11; h=from:subject:message-id;
 bh=xDPU5/WR/DOItge+3jUBq86Ewu2Sv0PMqQXM3HQXCuA=;
 b=owGbwMvMwCVmvC9341tRgSLG02pJDNk66mUlP3VKj/RknpimuzEx+NWjh9rG5u3JGR+XFFqut
 2VyfX6go5SFQYyLQVZMkYW1wTB1/gm2gEL9eYdg5rAygQxh4OIUgInkXWRkmCl2MOL+vbdCT09u
 /CYj43ta2ab90YImhh07b88LqJ9wIY/hr9SkntpkD40nE/bESfx5uXclv5i4+M8bF3Ob9AqOMCu
 acgAA
X-Developer-Key: i=jerome.berclaz@proton.me; a=openpgp;
 fpr=058031659FC80650712F9EC233BE6DB1ED151072
X-Endpoint-Received: by B4 Relay for jerome.berclaz@proton.me/2026-11 with
 auth_id=1658
X-Original-From: Jerome Berclaz <jerome.berclaz@proton.me>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 20:14:26 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: jerome.berclaz@proton.me
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jerome Berclaz <jerome.berclaz@proton.me>

On ODM production secure devices, the encrypted warm boot image built
by warmboot_prepare_code() is corrupt, and the boot ROM rejects it.

encrypt_wb_code() expects its source to have the same layout as the
image, a header followed by the code, and skips the first 0x20 bytes
(up to random_aes_block) of both. But it is called with wb_start, the
bare code without a header, as the source. As a result, the header
fields after random_aes_block (length_secure, destination, entry_point,
code_length) hold code bytes 0x20-0x3f instead, the first 0x40 bytes of
the code are missing from the image, and 0x40 bytes past the end of the
code are read. The boot ROM decrypts the image, finds invalid header
fields and rejects it.

Fix this the way the unencrypted case already works: copy the code
behind the header first, then encrypt the header and the code in place.
Also stop on an encryption error instead of signing a partly written
image.

Tested on a Tegra30 device (Microsoft Surface RT, ODM production secure)
with a port of this code, by decrypting the generated image with the
device's SBK. Before this change, the destination and entry_point fields
held code bytes. After it, the header is as expected (destination =
entry_point = NV_WB_RUN_ADDRESS, correct lengths), the CMAC is valid and
the code is intact; the device resumes from LP0 with the Tegra30 warm
boot code added later in this series, which builds its image the same
way. On Tegra20, an LG P990 (not fused, so the image is neither
encrypted nor signed) resumes from LP0 with this change. The encrypted
path is only build-tested on Tegra20.

Fixes: f230bc6cf7b1 ("ARM: tegra: Add LP0 support for ODM production")
Signed-off-by: Jerome Berclaz <jerome.berclaz@proton.me>
---
 arch/arm/mach-tegra/tegra20/warmboot.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/arch/arm/mach-tegra/tegra20/warmboot.c b/arch/arm/mach-tegra/tegra20/warmboot.c
index 3fd39fe3c..153d74e03 100644
--- a/arch/arm/mach-tegra/tegra20/warmboot.c
+++ b/arch/arm/mach-tegra/tegra20/warmboot.c
@@ -284,12 +284,20 @@ int warmboot_prepare_code(u32 seg_address, u32 seg_length)
 	dst_header->entry_point = NV_WB_RUN_ADDRESS;
 	dst_header->code_length = length;
 
-	if (is_encrypted)
-		encrypt_wb_code((u8 *)wb_start, (u8 *)dst_header,
-				length + sizeof(struct wb_header));
-	else
-		/* copy the wb code directly following dst_header */
-		memcpy((char *)(dst_header + 1), (char *)wb_start, length);
+	/* copy the wb code directly following dst_header */
+	memcpy((char *)(dst_header + 1), (char *)wb_start, length);
+
+	/*
+	 * Encrypt in place, from random_aes_block on: the header fields the
+	 * boot ROM checks after decryption (length_secure, destination,
+	 * entry_point, code_length) and the code that follows them.
+	 */
+	if (is_encrypted) {
+		err = encrypt_wb_code((u8 *)dst_header, (u8 *)dst_header,
+				      length + sizeof(struct wb_header));
+		if (err)
+			goto fail;
+	}
 
 	if (is_signed)
 		err = sign_wb_code(seg_address, dst_header->length_insecure);

-- 
2.53.0


