Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F56606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qYn/sAGL;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=P/R1ah5I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B172482254;
	Wed, 16 Dec 2026 13:45:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NZlfhLT90DOW; Wed, 16 Dec 2026 13:45:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0AB8482256
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428742;
	b=rFAzdOHIZU1SH1f2yUW5rxbMk5Zi3e2sytSjYM74/CgBsBlU3bX5fGuQETd4dk6Soqqs
	 m13NrJayJVFy0+rUu66I8LepJCNE76l4rmlz5STtEWqFJT/gFmWoM3i4J5aDvqLsA/qZC
	 ckS9arLe9/ekeTGvAm2KMpCaIcACwBJ8AzAgp0eWg88PJh7DCTquihCoMmuB82bZmHtug
	 klL5BP1Qhhjk1wuZUXGw0OADjW/FAfr+RoI5yfHaVK40PGu2CE52+MBwozjzA+lGKZL75
	 lP44iEz4U2ufKEzo2PYccLY9eC7Ja9HnJeG/VwGYIGRez/MbajGl03EXWf/DoIzmKJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428742;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=PIYINaRU4ERoxbOvOwEnP0u3msTa081GFfqjiqNDmB8=;
	b=pl8WwmJO/MORp8UQxCXGDQnvIghe7Ca9qRz5Egc5HFelIO+DjXmlOKimrVepPdtTO3Ai
	 2qIIzJmG6bSuWoEMeHWkB/1fzSCdHEZvc7ZRs5Jw0CDgsNS0h4jhAW95vKdBJaZrCyvZL
	 DrU7r4XctKDWW9iXXOXIUGyz6gvGdkDHC0f81vO4BX7oe1LM96T6mIVKKFvUXn5alpQYw
	 jZNGiYskrRCMxgQz1paPmw7ASSHUx5+J571kayv4gx9RFNezHMHOuMidfP0QLa5i66KAr
	 qPLSEqWvxWL100SnIodL0s2sOuL9qQ34R1Wu0BvWZB55wK5q9ZC1xfMcV+hHFdyZFFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428742;
	bh=PIYINaRU4ERoxbOvOwEnP0u3msTa081GFfqjiqNDmB8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qYn/sAGLeAA8RK/LRzNGG+n512m40xH4ZzkkTxtTqAd1HJhN8uoC/37nIs++n/Cw/
	 INhcnLU8EGxyfjZdpZhJL1lG+TQRBZkFqixRNUHtdRJZz/D7FT86EeHT/cYvOgx5cg
	 zZlRw59bYpxtbrBtd76SFKPNk9a4dW6faTMsfz2TIxpS+sBKqOPa9yVQQ5LGoKWFNY
	 PZk9a7YEy3whV2OrwALGPiuR4eOTE7V72XZ6+ThyfQqn8PTF9PRrb3sfDusquXX4ET
	 HAkLC3B/4eWk+W2wOpk852lCdRB01Lr7I7QhUjSUtuTdRujy7Ye9MQtESYCmJm8+fU
	 +Vpw8JcOsPbgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0AB8482256;
	Wed, 16 Dec 2026 13:45:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D8001372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BDF254008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SF3-mZe90Bq5 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2896D400CB
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=vincent.stehle@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com
 header.a=rsa-sha256 header.s=foss header.b=P/R1ah5I
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2896D400CB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:35 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3A8ED143D;
 Wed, 16 Dec 2026 05:45:32 -0800 (PST)
Received: from [127.0.1.1] (X72Y076X74-2.nice.arm.com [10.34.84.47])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0689C3F632;
 Wed, 16 Dec 2026 05:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797428734; bh=DtfYmSj6v79V/d3Z/wQe8LBHdQSHyetE0B1F+m8lgu4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=P/R1ah5IM8FNHlTErXUGjI1D2+dMNbU9DYbC+EmSlxy9oD3AKGuZ2MvpgU5lSIpjY
 +NY2cnVa0UaM8pjAulJm3QMEWnX0nwoWzeVj1229xH1hOPg4KInRmlyhf7YQuHwYsQ
 AOJeuRYZE4HE3qDvgQFWk7wKPGbOqDPx6b4rYBAA=
From: =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Date: Wed, 16 Dec 2026 14:45:28 +0100
Subject: [PATCH 2/2] efi_selftest: reproduce divide-by-zero condition in
 SetVirtualAddressMap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-svam-v1-2-b8e61f600208@arm.com>
References: <20261216-svam-v1-0-b8e61f600208@arm.com>
In-Reply-To: <20261216-svam-v1-0-b8e61f600208@arm.com>
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1652;
 i=vincent.stehle@arm.com; h=from:subject:message-id;
 bh=DtfYmSj6v79V/d3Z/wQe8LBHdQSHyetE0B1F+m8lgu4=;
 b=owEBbQGS/pANAwAKActJ+FZ2owaUAcsmYgBrIpX749AWthN+JNVt8VODqczeWcGwTjbjnIiaV
 uclc298DM6JATMEAAEKAB0WIQTXYBSgjlpQEXB4KmzLSfhWdqMGlAUCayKV+wAKCRDLSfhWdqMG
 lIZGCACmnXZFcqMwRWg29rIIzBfJfqxeCDbUpMcPB+gdzwrwZRdvHkoEvZfHBQCcabTDNnTTGoF
 sl9mWcEZwnF/yjsEHUwVMJ75JLRnA1lMQ+rz4Gcmbti8X3lmK139LtEm9I7j/lSUg3zEBuCCK1L
 53xqccOpgMcsoXI4CaOgGXKxek5JKWSYwDG4AIL2PrsiwkYF+oE/O9S+nK0NF92kKTW4kYLJQG+
 8kU5NQAHzshlK392sPZge1+8FSJKj19EZqYRNbf8KhtY5CMSlJfo2vyBQlCYEQxS07aJjg3Dv2M
 4Ya+3fMYMPeKzS8Esn2JeX6gNb0WOoYRRaxltPcy6U0IKRYh
X-Developer-Key: i=vincent.stehle@arm.com; a=openpgp;
 fpr=D76014A08E5A501170782A6CCB49F85676A30694
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enhance the SetVirtualAddressMap() selftest to test the case of a zero
DescriptorSize. This, to reproduce a divide-by-zero condition.

To make sure to catch divide-by-zero conditions on all architectures,
the sandbox should be compiled with the following additional flags:

  KCFLAGS="-fsanitize=integer-divide-by-zero \
           -fsanitize-undefined-trap-on-error"

Run the test on the sandbox with the following command:

  ./u-boot -T -c "setenv efi_selftest virtual address map; \
                  bootefi selftest"

Signed-off-by: Vincent Stehlé <vincent.stehle@arm.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>
---
 lib/efi_selftest/efi_selftest_set_virtual_address_map.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/efi_selftest/efi_selftest_set_virtual_address_map.c b/lib/efi_selftest/efi_selftest_set_virtual_address_map.c
index 8bcf89274ce..c0821c9890e 100644
--- a/lib/efi_selftest/efi_selftest_set_virtual_address_map.c
+++ b/lib/efi_selftest/efi_selftest_set_virtual_address_map.c
@@ -176,6 +176,15 @@ static int execute(void)
 {
 	efi_status_t ret;
 
+	/* Try with a zero descriptor size. */
+	ret = st_runtime->set_virtual_address_map(map_size, 0, desc_version,
+						  memory_map);
+	if (ret != EFI_INVALID_PARAMETER) {
+		efi_st_error("SetVirtualAddressMap returned %u\n",
+			     (unsigned int)ret);
+		return EFI_ST_FAILURE;
+	}
+
 	ret = st_runtime->set_virtual_address_map(map_size, desc_size,
 						  desc_version, memory_map);
 	if (ret != EFI_SUCCESS) {

-- 
2.53.0

