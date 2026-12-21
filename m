Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCBD606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zGJBk54Z;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=c7ox/ArU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C41CD80D74;
	Mon, 21 Dec 2026 02:54:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qz9CakvN43MR; Mon, 21 Dec 2026 02:54:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71B8D80DA2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821681;
	b=hhX5csDsUGndDpveRGQJ6LOR7EtxFvqSmJYgaIsqRmlT6dsj1dJ9DWyt+jmlRRbPw7RS
	 XnWgTXM7Znhx0GKo1ZPjsGpHDFq1IWM3MliT3d+Cd2FEtQi82ioADHNS6UsViPYM9VPMw
	 yq5PYwBg4VPDOU6Zm/cQC+9DwT4RkcQY8qlA/vl3YcFP3ft9BwrXufS6NiHQnFkxMK2Hk
	 Dhli6dYCbXyBy2gm3ewhY4Fjpzdj0QQhUMlr+4K78FjTUJg18bjcWBBaBBlJUtwl54Zu+
	 ioCN20ohC+nzetYpnblzkVa2yASM6ZOYDzjQllt6IA5SxkEB2Mm/+6TmJ/O8RgCq6UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821681;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IQbRCQ++Yqeh28/yceMJOtRsRzau09fh7iZ5KxC/Z+s=;
	b=p5YhA85fxBaEeeCeN15LzmgiuBFIwE/+A9JQfkPIt5mKlLCAm3HHIREkKc9jvyKDPke6
	 dLRUbODmKtV7qOvvZEv1uq2d/63qzUmRLzypnhe/XT/aF1386ozMgnXOzM23FjWLxlaPI
	 kezmnmlptKoKreliemrG9/8lc2a9WfapPGSIivNvDmVlegpP0a+q73r6bpzp2x8bXJK99
	 UcSdhMCsXaKlS5MQ92aVEfykVUGe0cj7etAwdQvVU34jr6/4PlaOFYs4M+RICKhCGjo/P
	 QWkITzqcTWzYa8aiE9SRT/tdCDHFR2YX+KX18FITvHXV7lO0+PXIhtG5/BrmnQPqc3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821681;
	bh=IQbRCQ++Yqeh28/yceMJOtRsRzau09fh7iZ5KxC/Z+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zGJBk54ZSQ2awdlotjomzDbFF7irigp3olVlYHMJPNVtNuIPFM0JCjESQHy6jeN/F
	 eeoU893IXP+0N2nCbHYhJr0nkzDBXet/lISQsI6MeL4ePM0e9d4hw3wpxH/Nkd6JQY
	 fXchcDSTnrQi4z7lXV5OVmmWaRJSjxg26zjujWDGOJNoELSfWWJ3WJOBdh+d1iWosg
	 pu1STyWPkKi8DbVTVW9ghfCfnLsD1f/VhZbE+prLfbAvwmRJxFek8Y4uDYDtJ8jd2g
	 AImo5Zqf5GSDM/xUrA1FR5OlFiz/EOHmfM8O71x4KohtnkuosZ0V67TwoNj59k3x2e
	 FiJyR3brn7UMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71B8D80DA2;
	Mon, 21 Dec 2026 02:54:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C24ADA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D79040585
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ny_zQv-NSjQ8 for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:43:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A581F40582
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=c7ox/ArU
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A581F40582
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:48 +0000 (UTC)
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id BC69E3F6E8
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821026;
 bh=IQbRCQ++Yqeh28/yceMJOtRsRzau09fh7iZ5KxC/Z+s=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=c7ox/ArUxwMpcummLQGibJ9+Ldh6q8Qt3go2YUx8zI6O26Q0gSMrEnfuS/WGNnDm9
 vUALq6OtRnDzjRm5G9eQva75ku/8Ewzlm3r4TLrDieFEJaJOqi9Kcumavkg4ocKSLW
 Z2Apx59SuQoIDZkd0Ums72NAGNVUaCgkzyWc7U6+45+R8MPMfZsiUhvQAGZ+aYhbeo
 lMbqWMGVxS2/av7qRghszIwaK36qYkdZN889TJbW6PLMn2x59pxAbPKprmxI7KDTNT
 nWEeGeoH1OFOkH9xFoEZrTL79J4I1lWwkEyTZq6VQPyAdlWPnYMDHDgTjLffz/IsXf
 JPo7+vkhwr0Faj92y65h/vbHK4i05QWQJMA7V3UHWSE6Y0PTqxBkWE/O5lvL+kNLfV
 7edF/Om4p7ddpUGS4eL+Wy1nQtmtShvlOV0bW2hw3oOxRwXW38v/CSd9CE8IBTuekb
 LpqOgEp7MUqZqdg8fZw3RYb43i+huEg+0kWzxZzPB/02KvH3dv4DYmog1/hT+Jzw1p
 x3nqjrS+PIN3PDKxH2v5hqZNV/vzepDydFi6s4iyLuMRiOJdjVrnoOndHwjh1y9nwI
 xP+3aWNCR8KfrjIVjPca6d4xxfT7i9uMBLOWUlTwXgqDcK9HmEC1ToY4LCASyJqEOB
 E7IIHG9ju2N9BLB431PUJu0o=
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f57e02b289so14615375ad.2
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:43:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821025; x=1798425825;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IQbRCQ++Yqeh28/yceMJOtRsRzau09fh7iZ5KxC/Z+s=;
 b=rvPRcOZ+l2+rDGgde9FGTipz8FWYvZDRWXpgdcflg2Ta91dEiW857CcLQAaIbJ8Au2
 pbaYHA0TrobKUNTJntLADbzDqja4qfoGMeASQop0DeCtluohjETq3xey+4+ZEBUHpbSe
 Tkte/R+1I/a75YHlS7NCzxXS6JheD0woUb9Dz0yrnne1McJRWTbm0j5tNE4fOtszELxC
 r86kewkqyJQfgoWrVAluFhYhj3n3jzNJFtqei+GcDcY6F/4xRuPyNCvxq+l545a/HZbF
 WdAq50K/pY/pgRHLGQ0TqGEr6AVZSHN+aIINTN46G9hRVPYXrlrezVPnT2kIepIlQ2s+
 9GBQ==
X-Gm-Message-State: AB4q+uGV7wIsc5jfKzN5FkipRcA2hja9RNIhiXdGpEVv25GoLBUs8geY
 5u+q3U7E7cZCMWS2OoYuwCWQKQeGJ++0z69eX+qzJeUwCFCBlmjTcAs8WnxqfRK45BVnfM4pKbm
 yHkxNHaRZWAbvbJoo94l6opcvMCvwHXNlreO09tnVwyCXwzsxjfu5rxDSZfsdcHZ66q1pTuHFN4
 9AZ3U91WvBsrFwQPoU5Q==
X-Gm-Gg: AZFdTZcJFF7Vb48mNKjSuh6dnF/CIwdmaGDs+KTAU91MqNKG2fljr7q0dVWKf3B/7/5
 3HEj5Y1gaLZGPT39xoHt5zVyEVs39qpBUMdWEX+9Z5mL9XS41Dk6lP0FaN/kAzBj5YHFDkqx/b9
 EumrslKOOgSCDgnRgJ0+aQ++k9nvurxVl8mx4h66wAU9jS/yNvDO/3bHWLlfk5XWlfFEvP/SSfV
 4TDIvmxtE/3nTBpMtq9BKoeMMCnKn3SXwjt8hN87Jf1PIhOqyi1+CzQOELk2Nnw42W3eaMsb9IA
 7cePMJrYrNeU4ImlTKIWD1utd2GTJxcHsiA1HbdjSKc3S3UKMUhBF1BcKtWlIY4ktRQuyhsfR1F
 b+7FpLSe1s7k/HDpAdvwtOqNFa9sk7F9unu48v5lvva8yOQiNb0/ZolK2rkWZ5ZwsPUP8J4Mb7F
 ztO3eacOypeuxkO6ysq2Dwi68eZZ1DJso9O5ID2H61+BWDTtKcOO6+vktyNJ7rfzp9guGSDk4=
X-Received: by 2002:a17:90b:1d49:b0:3bb:9904:9a5a with SMTP id
 98e67ed59e1d1-3bb99049c70mr187541a91.4.1797821024950; 
 Sun, 20 Dec 2026 18:43:44 -0800 (PST)
X-Received: by 2002:a17:90b:1d49:b0:3bb:9904:9a5a with SMTP id
 98e67ed59e1d1-3bb99049c70mr187532a91.4.1797821024453; 
 Sun, 20 Dec 2026 18:43:44 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm3594912a91.1.2026.12.20.18.43.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:43:44 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 3/4] cmd: pstore: decompress the dump records
Date: Mon, 21 Dec 2026 02:39:34 +0000
Message-ID: <20261221024043.75144-4-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221024043.75144-1-aristo.chen@canonical.com>
References: <20261128074801.11306-1-aristo.chen@canonical.com>
 <20261221024043.75144-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 02:54:28 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux compresses the dump records by default. For such a record, pstore
display only prints "Compressed buffer, display not available", so it
shows none of the panic and oops messages of a kernel that has its
default configuration. pstore save writes the record compressed, to a
file whose name ends with .enc.z, as Linux does with a record that it
cannot decompress.

Linux 6.6 and later compress these records with deflate, without a zlib
or gzip header, and do not decompress a record into more than 3 times
what its zone can hold. Linux 4.17 to 6.5 use the same format by
default. zunzip() reads this format, so use it to decompress a record
into a buffer of 3 times the zone size. Display the result, or save it
under the name that Linux gives to a record that it has decompressed,
without .enc.z.

Nothing changes when CONFIG_GZIP is disabled. Otherwise, a record is
handled as before when zunzip() fails on it, after the error message of
zunzip(), and when there is no memory for the buffer, after a message
about that. zunzip() fails on the records that Linux 4.16 and older
compress with zlib, which adds a header. It also fails on the records
of the other algorithms that Linux 6.5 and older can be set to use, but
not on all of them.

Nothing in a record tells which algorithm it was compressed with, and
data that is not deflate can inflate without an error: in a sandbox
run, zunzip() returned 0 for about 1 in 200 records of random data, and
as often for LZ4 blocks made from kernel messages, with 162 bytes of
output at most. Linux has started the text of every dump with a line
such as "Panic#1 Part1" since pstore was added, so only take what
zunzip() returns for the text of the record when it starts with such a
line: the reason, the number of the dump and its part. Otherwise handle
the record as before, without a new message. Linux 4.17 and later do
not look at the text that they decompress.

The buffer is large enough for the deflate records of Linux 4.20 and
later, and of the 4.19 stable kernels that got the same change: their
text is at most 100/45 of what a zone can hold. Linux 4.17 and 4.18,
and 4.19 without that change, size their own buffer from the record
size, or from 1024 bytes if that is more and there is a console zone,
so the text of a record in a smaller dump zone can be up to 1828 bytes.
Such a record is kept compressed as well when its text does not fit.

Suggested-by: Piotr Kubik <piotr@kubik.pl>
Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2:
- Only take what zunzip() returns for the text of a record if it
  starts with the line that Linux starts each dump with: data that
  is not deflate can inflate without an error (Piotr)

 cmd/pstore.c             | 132 ++++++++++++++++++++++++++++++++++++---
 doc/usage/cmd/pstore.rst |  13 ++++
 2 files changed, 137 insertions(+), 8 deletions(-)

diff --git a/cmd/pstore.c b/cmd/pstore.c
index 7468e8824e2..20606b99b2a 100644
--- a/cmd/pstore.c
+++ b/cmd/pstore.c
@@ -8,11 +8,13 @@
 #include <div64.h>
 #include <fdtdec.h>
 #include <fs.h>
+#include <gzip.h>
 #include <log.h>
 #include <mapmem.h>
 #include <memalign.h>
 #include <part.h>
 #include <fdt_support.h>
+#include <linux/ctype.h>
 #include <linux/log2.h>
 
 struct persistent_ram_buffer {
@@ -151,6 +153,99 @@ static u32 pstore_get_buffer(u32 sig, phys_addr_t buffer, u32 size, char *dest)
 	return dest_size;
 }
 
+/**
+ * pstore_skip_digits() - Skip the digits of a number
+ * @ptr: Start of the number
+ * @end: End of the text that holds the number
+ *
+ * Return: address after the last digit, or NULL if there is no digit at @ptr
+ */
+static const char *pstore_skip_digits(const char *ptr, const char *end)
+{
+	const char *start = ptr;
+
+	while (ptr < end && isdigit(*ptr))
+		ptr++;
+
+	return ptr > start ? ptr : NULL;
+}
+
+/**
+ * pstore_is_dump() - Check that a text starts as the dumps of Linux do
+ * @text: Text of a dump record
+ * @len: Length of @text
+ *
+ * Linux starts the text of each dump with a line that has the reason of the
+ * dump, the number of the dump since Linux started and the part of the dump
+ * that the record holds, for example "Panic#2 Part1".
+ *
+ * Return: true if @text starts with such a line
+ */
+static bool pstore_is_dump(const char *text, u32 len)
+{
+	const char *end = text + len;
+	const char *ptr = text;
+
+	while (ptr < end && isalpha(*ptr))
+		ptr++;
+	if (ptr == text || ptr == end || *ptr != '#')
+		return false;
+
+	ptr = pstore_skip_digits(ptr + 1, end);
+	if (!ptr || end - ptr < 5 || memcmp(ptr, " Part", 5))
+		return false;
+
+	ptr = pstore_skip_digits(ptr + 5, end);
+
+	return ptr && ptr < end && *ptr == '\n';
+}
+
+/**
+ * pstore_unzip() - Decompress the data of a dump record
+ * @src: Compressed data, which follows the header of the record
+ * @size: Length of @src, returns the length of the decompressed data
+ * @zone_size: Size of the dump zones
+ *
+ * Linux 4.17 and later compress the dump records with deflate by default,
+ * without a zlib or gzip header. Since Linux 4.20, the text of such a record
+ * is not larger than 3 times what a zone can hold, so use a buffer of 3 times
+ * the zone size.
+ *
+ * A record does not tell how it was compressed, and data in another format
+ * can inflate without an error, so only take a text that starts as a dump.
+ *
+ * Return: decompressed data, to free() after use, or NULL if @src cannot be
+ * decompressed to the text of a dump
+ */
+static char *pstore_unzip(char *src, u32 *size, u32 zone_size)
+{
+	u64 dst_size = (u64)zone_size * 3;
+	unsigned long len = *size;
+	char *dst = NULL;
+
+	if (!IS_ENABLED(CONFIG_GZIP))
+		return NULL;
+
+	/* zunzip() takes the size of its buffer as an int */
+	if (dst_size <= INT_MAX)
+		dst = malloc_cache_aligned(dst_size);
+	if (!dst) {
+		printf("Cannot allocate %llu bytes to decompress a record\n",
+		       dst_size);
+		return NULL;
+	}
+
+	/* On success, len is the length of the data in dst */
+	if (zunzip(dst, dst_size, (unsigned char *)src, &len, 1, 0) ||
+	    !pstore_is_dump(dst, len)) {
+		free(dst);
+		return NULL;
+	}
+	*size = len;
+
+	return dst;
+}
+
 /**
  * pstore_round_size() - Round a zone size down to a power of two
  * @size: Zone size, can be 0
@@ -338,7 +433,7 @@ static int pstore_display(struct cmd_tbl *cmdtp, int flag,  int argc,
 	int type = PSTORE_TYPE_ALL;
 	struct pstore_zones zones;
 	phys_addr_t ptr;
-	char *buffer;
+	char *buffer, *data, *unzipped;
 	u32 size;
 	int header_len = 0;
 	bool compressed;
@@ -399,13 +494,21 @@ static int pstore_display(struct cmd_tbl *cmdtp, int flag,  int argc,
 				continue;
 			}
 
+			data = buffer + header_len;
+			size -= header_len;
+			unzipped = NULL;
 			if (compressed) {
-				printf("Compressed buffer, display not available\n");
-				continue;
+				unzipped = pstore_unzip(data, &size,
+							zones.dump.size);
+				if (!unzipped) {
+					printf("Compressed buffer, display not available\n");
+					continue;
+				}
+				data = unzipped;
 			}
 
-			pstore_print_buffer("Dump", buffer + header_len,
-					    size - header_len);
+			pstore_print_buffer("Dump", data, size);
+			free(unzipped);
 		}
 	}
 
@@ -459,7 +562,7 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 {
 	struct pstore_zones zones;
 	phys_addr_t ptr, ptr_end;
-	char *buffer;
+	char *buffer, *data, *unzipped;
 	char *save_argv[6];
 	char addr[19], length[19];
 	char path[256];
@@ -508,11 +611,24 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 			continue;
 		}
 
-		sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(buffer + header_len));
-		sprintf(length, "0x%X", size - header_len);
+		data = buffer + header_len;
+		size -= header_len;
+		unzipped = NULL;
+		if (compressed) {
+			/* As in Linux, save it compressed if this fails */
+			unzipped = pstore_unzip(data, &size, zones.dump.size);
+			if (unzipped) {
+				data = unzipped;
+				compressed = false;
+			}
+		}
+
+		sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(data));
+		sprintf(length, "0x%X", size);
 		snprintf(path, sizeof(path), "%s/dmesg-ramoops-%u%s", argv[3],
 			 index, compressed ? ".enc.z" : "");
 		do_save(cmdtp, flag, 6, save_argv, FS_TYPE_ANY);
+		free(unzipped);
 	}
 
 	sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(buffer));
diff --git a/doc/usage/cmd/pstore.rst b/doc/usage/cmd/pstore.rst
index b8e2a478421..ca2b78fdb34 100644
--- a/doc/usage/cmd/pstore.rst
+++ b/doc/usage/cmd/pstore.rst
@@ -94,3 +94,16 @@ Or saved to an existing directory in an Ext2 or Ext4 partition, e.g. on root
 directory of 1st partition of the 2nd MMC::
 
     => pstore save mmc 1:1 /
+
+Linux compresses the dump records by default (Linux config option
+PSTORE_COMPRESS). With CONFIG_GZIP, U-Boot decompresses the records that Linux
+4.17 and later compress with deflate, which is the default algorithm up to
+Linux 6.5 and the only one since Linux 6.6. It does not decompress a record
+into more than 3 times the size of a dump zone, which is enough for these
+records since Linux 4.20. A record does not tell how it was compressed, so
+U-Boot only takes what it has decompressed for the text of the record when it
+starts as Linux starts each dump, with a line such as ``Panic#1 Part1``.
+
+When U-Boot cannot decompress a record, 'pstore display' does not show it and
+'pstore save' saves it compressed, in a file whose name ends with ``.enc.z`` as
+in /sys/fs/pstore under Linux.
-- 
2.43.0

