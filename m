Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD36606A322
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 13:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=BtNrW241;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=K51E0xj8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44CBD60A7F;
	Wed, 16 Dec 2026 13:45:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qrjktaHNEhgO; Wed, 16 Dec 2026 13:45:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 687956087E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797428738;
	b=Bapoi5O3NJSnv/7gk6jJV9QlmS2a41GaHAe2asKA0mHev8BcI/cKjvo8EVhAGXrPqTaD
	 m54T7kXQZtnELQ9Zx3B0JownWKugWTWnfzSYkXEfWXj/Yy6VY+CGfAh+ZvEulmt2amiWp
	 E++xS0PMAjONbo0CIlGqiCRySJbmSek24KSfPHLUVEIjMOqgjDSpRLksfjiUu/L5zoexD
	 48bykAYVH5VIiozzGLZvz/fyW/a3BlpJGaGQ8Eb5+cH1YfnSjIP9GZhNp+90eb5XpP1Wt
	 3WMhq/sfXMCm3/Mt69wHrHnBNNlPH8M08NLQ/ASbr6AvX68PojObGZmeOuBAb8fW6uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797428738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9wyORcN2YH8aahZVbMWk0M6wsoRYXoD98R6+3KqV+uA=;
	b=N9gpsKkFdFwc9btRVlE7ZhYaNzWf/fdyiQJiUdLYB+TzmHx4lPRziMhPY0b4VX8f/Hyg
	 5dfKJP8YTauP04CxWxgogtYXsUDJEg+lQFiLRO7MAG/VonR4qxtoOIob7/iS0LERRT+5/
	 PD7N5d7HgnwjyV7FTybOensi7B6wVQOG6/rhXdWBs10OCU79u7RMYrKsA6e9EGPeO6NN6
	 5Nx8gShQasQUpDw/PslNaUCD7lIz3Blg7SNI0e8SB7ixQJtA35bHBn8UKztJYaYr0YGpl
	 TUkHheRQL25JgZgF5K8O6HAmXjqJo92fnCmDzXz6PBoIGb7pbxMTHAHVJhWj/CHhXNw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797428738;
	bh=9wyORcN2YH8aahZVbMWk0M6wsoRYXoD98R6+3KqV+uA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BtNrW241P6/4sjAX17KYkzzYb+zjEynNuRyhMKhABz+5bpq+ASqG/OhAKnfiR/MPI
	 Sg+gnLewOiALkBuUDGjsDbuQYvNpq/MWon/G0tJRZvtJ1001UlB1FeXv+V+xd8n1Tm
	 xiK5diDNnzVZeZIRm/q/Yeo/qT4ypSrCd0UxSXm5yruBNMp0Hc9KtYMsGmeX688szJ
	 OU5kgs6pGZrLoGP5k8hcugSBmPctqOSmx4JZEn5J0UoI5uGrDSq2hSFTJgWKS7TmpH
	 a0+5YmuMX0m6sNpTija2KXyvK0866o8ezuYMmTBW3BbagR6jvxwNpUM5BPmQqPjybq
	 2RDqU1kxt6x5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 687956087E;
	Wed, 16 Dec 2026 13:45:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A8E5F372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E1F6405F3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5JJ3229EBlz for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 13:45:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6A24D4008E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=vincent.stehle@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=K51E0xj8
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6A24D4008E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 13:45:34 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EBD2F1476;
 Wed, 16 Dec 2026 05:45:30 -0800 (PST)
Received: from [127.0.1.1] (X72Y076X74-2.nice.arm.com [10.34.84.47])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B30DF3F632;
 Wed, 16 Dec 2026 05:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797428733; bh=Dy5XT6vxx6xNNbx4IczrUVJbf4It4Gp+I1VBxZzdu1o=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=K51E0xj846SO6y8IvGczWEQDAa0zWWY2gPr0L4t+k2QhVU7iH6xBSzPThJpXjT7Y+
 sjL3Fqe5g3sTQ+Urtl2oDJO1qSSQuSXrtVnWDZ/CPdQ5pof9bgoC+lRzEjUfZO1ZGL
 arcygX5jQLoJ3n/1nbdlyCVXQTNJB7c9YLwFfsic=
From: =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Date: Wed, 16 Dec 2026 14:45:27 +0100
Subject: [PATCH 1/2] efi_loader: prevent divide-by-zero in
 SetVirtualAddressMap()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-svam-v1-1-b8e61f600208@arm.com>
References: <20261216-svam-v1-0-b8e61f600208@arm.com>
In-Reply-To: <20261216-svam-v1-0-b8e61f600208@arm.com>
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1366;
 i=vincent.stehle@arm.com; h=from:subject:message-id;
 bh=Dy5XT6vxx6xNNbx4IczrUVJbf4It4Gp+I1VBxZzdu1o=;
 b=owGbwMvMwMV42vNHWNlitimMp9WSGLKVpv5eqdjcocfZvumwcPLL10ym9vPWnkxT+hIw5QvX9
 f4mjsVrOxmNWRgYuRhkxRRZrieILOiLChAsqNDKgRnEygQyhYGLUwAmIpbBwbDFtbct7HXI8a3a
 wU2VzUpmLL0xJU9OnQ82M/yUMb3NrFDt+kSL9pgpBzQb82s3TFWTat5x3j2xjqvVdkHM+4OygT7
 +h0reHbOYGabhljZTZy5DeDTfY8ZbW5s8//Dl7mztn3b3hrlULe+R9Bxr4RqZjpOujyeldgo1Lj
 HRfeF4pjhnAs/NhNLKdJukghzJa1MvzTrwtKj27ZNdKk/ybPt3S0VxXd6c2K4Q8Wryidjmn9zrF
 /GeK+YXntjdMDtyft2cVSyJT0skvjVGB8pGMhbYz1y1/9emRn8FQwWBq6unhwQ+EI/6Vi/eqTAz
 +s/ENV1WifrvviquOub/fkmHMc+XicYbYlcnNHz51t4PAA==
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SetVirtualAddressMap() EFI function uses its DescriptorSize input
parameter to divide MemoryMapSize before checking parameters validity.
If DescriptorSize is zero, this can result in a divide-by-zero, which is
undefined in C.

Move the division after the parameters validation to prevent this.

Signed-off-by: Vincent Stehlé <vincent.stehle@arm.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>
---
 lib/efi_loader/efi_runtime.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/efi_loader/efi_runtime.c b/lib/efi_loader/efi_runtime.c
index 73d4097464c..9ba90ab9bbd 100644
--- a/lib/efi_loader/efi_runtime.c
+++ b/lib/efi_loader/efi_runtime.c
@@ -837,8 +837,7 @@ static efi_status_t EFIAPI efi_set_virtual_address_map(
 			uint32_t descriptor_version,
 			struct efi_mem_desc *virtmap)
 {
-	efi_uintn_t n = memory_map_size / descriptor_size;
-	efi_uintn_t i;
+	efi_uintn_t n, i;
 	efi_status_t ret = EFI_INVALID_PARAMETER;
 	int rt_code_sections = 0;
 	struct efi_event *event;
@@ -852,6 +851,7 @@ static efi_status_t EFIAPI efi_set_virtual_address_map(
 
 	efi_virtmap = virtmap;
 	efi_descriptor_size = descriptor_size;
+	n = memory_map_size / descriptor_size;
 	efi_descriptor_count = n;
 
 	/*

-- 
2.53.0

