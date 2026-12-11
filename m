Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BFC606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 07:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=fBFHzaVG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C03D681EE0;
	Sat, 12 Dec 2026 07:02:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CS4P6HoBAmhi; Sat, 12 Dec 2026 07:02:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6977F81EE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797058957;
	b=ISALcohVM5cJX3HzPSOcd/sVN4pFfA66Qz6GIJeYgIVp5t4sFiAbaB4o0ho5d5XGiLv6
	 oW2Ds9XHCrR9ZZWJsQ+YbVy1Qi9XDJqXruP5B7Q9bxSxJJQA25XYSau3g8NDf3Zlxdw1h
	 JDO671bFtX27CLlycmbFmf3hw93A6hy4cQenQllciuBdc41FcL2IYDlzfRKQeKq6rB5AZ
	 R3P84G3JO3Erv4Jognez7fw5v87hblcawRiR0rpwsxUcuxKLwjKXO5cKL8+rY3zIZfDsE
	 vmCbh/9cNFWuwr6RFHUJrDlhYHp/u2bAuVYC/jEeuvK9VNUAM0Oi2RWmsLdK2rRMWuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797058957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:From:
	 Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authenticated-Id:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=MmNHb1R8/R66dpdPi1BfOacV+4vjfmfZjsZbMRMESsU=;
	b=Im7zoda1FWK1FAkTkquBIEzJvMHRmIJ5ZnNtn5xqggcJjCkbAjOS8Dny3Ln9GcCuyQWY
	 yhJPP24ebjIWPlhfhGPgEibWnkX4vYkNwu47Db7TUKAa5uQaPuzKWlHFUl8x/H5zC1Q12
	 TBG2xH9VyYNDFIcckcC6ZQOBFXcnHLZtGsuMvPKYFw2cLHcEKtATRL2fwjSk5Iz8s2S+Q
	 w4BSTw6X1lO2uxHUtMOjroyeDsz0e4sJJugv7ZNZVXM+W7SI3szkaFj82VdX3Z42/LuuF
	 K0IMUI8yLhNNNW3ERqgfnYYKqpw2Pg3c88fUh+1Vi0EsCua8AaBhVY0Y8uH5FYfaUUQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797058957;
	bh=MmNHb1R8/R66dpdPi1BfOacV+4vjfmfZjsZbMRMESsU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=fBFHzaVG+xHRU4nAK3ZOn4XocboP5tHIXTCfAniG+7nfCX7ZeCWJ/DLrz8Ujpk9aR
	 jSo1CpfR4+Q3UFuPqEcTbjC4e3101hfXVXAtvS427roaTn2mihBesGVHbkMPFRL8aW
	 FLyZ6+qdjLzyC/pJnkB+JUYdWXFTlpWA3+0tyLSKrKXOh0uWSUxvuktF4GZxQEavbX
	 RIvihZimXdtRzMowtMdlF44ovYJDjdJV//DhFbB9XsHBUFvUi4A/E0JXQleJWw1zwi
	 LJPjI4IHluwriHbYB3k+9Mc9wNTNr9ZzMwK9U0If1yuNp/n0y1gJmVfphBxdvOSGJ2
	 p/vjOFXICAatg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6977F81EE1;
	Sat, 12 Dec 2026 07:02:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D91BE372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BE5B340C24
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F6F265c42UZM for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 17:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90D2440C1D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=213.239.133.36
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.239.133.36;
 helo=mail-e681.seohost-mail.eu; envelope-from=piotr@kubik.pl;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kubik.pl
Received: from mail-e681.seohost-mail.eu (mail-e681.seohost-mail.eu
 [213.239.133.36])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90D2440C1D
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 17:59:04 +0000 (UTC)
Received: from static-46-238-236-132.awacom.net ([46.238.236.132]
 helo=localhost)
 by h84.seohost.pl with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.99.5) (envelope-from <piotr@kubik.pl>)
 id 1xc4Yj-00000005QMf-3CHp; Fri, 11 Dec 2026 18:37:29 +0100
From: Piotr Kubik <piotr@kubik.pl>
Date: Fri, 11 Dec 2026 18:36:48 +0100
Subject: [PATCH 2/2] cmd: pstore: decompress compressed dump records
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-pstore-deflate-v1-2-eba15f9a4133@kubik.pl>
References: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
In-Reply-To: <20261211-pstore-deflate-v1-0-eba15f9a4133@kubik.pl>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>, 
 Aristo Chen <aristo.chen@canonical.com>
X-Mailer: b4 0.16.0
X-Authenticated-Id: piotr@kubik.pl
X-Mailman-Approved-At: Sat, 12 Dec 2026 07:02:23 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_PSTORE_COMPRESS, Linux compresses the dmesg dump before it
writes it to ramoops, and pstore display prints only "Compressed
buffer, display not available". To read the panic log from U-Boot you
have to save the record and inflate it on another machine.

Since Linux 6.6 the only format is deflate without a zlib header,
which zunzip() handles, so decompress the record when GZIP is enabled.
The output buffer is 3 times the record size, the same limit Linux
uses in decompress_record().

Older kernels could use lzo, lz4, zstd and others, and the record does
not say which one. Some of that data inflates without an error, so the
result is used only if it starts with the "<reason>#<count> Part<n>"
line that Linux puts at the start of every dump. Otherwise display and
save behave as before, and save keeps the .enc.z suffix. A decompressed
record is saved without the suffix, as Linux names it in /sys/fs/pstore.

Tested on sandbox with the new test, and on qemu-x86_64 with a record
from a Linux 7.4-rc3 panic, read after a warm reset.

Signed-off-by: Piotr Kubik <piotr@kubik.pl>
---
 cmd/pstore.c                 | 137 +++++++++++++++++++++++++++++++++++++++----
 doc/usage/cmd/pstore.rst     |   9 +++
 test/py/tests/test_pstore.py |  62 ++++++++++++++++++++
 3 files changed, 198 insertions(+), 10 deletions(-)

diff --git a/cmd/pstore.c b/cmd/pstore.c
index 51d9ed93c..cb9b47099 100644
--- a/cmd/pstore.c
+++ b/cmd/pstore.c
@@ -8,11 +8,14 @@
 #include <div64.h>
 #include <fdtdec.h>
 #include <fs.h>
+#include <gzip.h>
+#include <limits.h>
 #include <log.h>
 #include <mapmem.h>
 #include <memalign.h>
 #include <part.h>
 #include <fdt_support.h>
+#include <linux/ctype.h>
 #include <linux/log2.h>
 
 struct persistent_ram_buffer {
@@ -229,6 +232,97 @@ static u32 pstore_get_zones(struct pstore_zones *zones)
 		   max(zones->ftrace.size, zones->pmsg.size));
 }
 
+/**
+ * pstore_skip_number() - Skip a decimal number
+ * @ptr: Start of the number
+ * @end: End of the text that holds the number
+ *
+ * Return: first character after the number, or NULL if @ptr has no digit
+ */
+static const char *pstore_skip_number(const char *ptr, const char *end)
+{
+	const char *start = ptr;
+
+	while (ptr < end && isdigit(*ptr))
+		ptr++;
+
+	return ptr == start ? NULL : ptr;
+}
+
+/**
+ * pstore_is_dump() - Check that a text starts as Linux starts a dump
+ * @text: Text to check
+ * @len: Length of @text
+ *
+ * Linux starts the text of each dump with a line "<reason>#<count> Part<n>".
+ *
+ * Return: true if @text starts with such a line
+ */
+static bool pstore_is_dump(const char *text, u32 len)
+{
+	const char *end = memchr(text, '\n', len);
+	const char *ptr;
+
+	if (!end)
+		return false;
+
+	ptr = memchr(text, '#', end - text);
+	if (!ptr || ptr == text)
+		return false;
+
+	ptr = pstore_skip_number(ptr + 1, end);
+	if (!ptr || end - ptr < 5 || strncmp(ptr, " Part", 5))
+		return false;
+
+	return pstore_skip_number(ptr + 5, end) == end;
+}
+
+/**
+ * pstore_unzip() - Decompress a compressed dump record
+ * @src: Compressed data of the record, after its header line
+ * @size: Length of @src
+ * @zone_size: Size of a dump zone
+ * @len: Returns the length of the decompressed data
+ *
+ * Linux 6.6 and later compress the dump records with deflate, without a zlib
+ * or gzip header. Older kernels could use other formats, and the record does
+ * not tell which one. As data in another format can still inflate without an
+ * error, only accept a result that starts as a dump.
+ *
+ * Return: buffer holding the decompressed data, which the caller must free,
+ * or NULL if the record cannot be decompressed
+ */
+static char *pstore_unzip(char *src, u32 size, u32 zone_size, u32 *len)
+{
+	unsigned long out_len = size;
+	int dst_size;
+	char *dst;
+
+	/* zunzip() takes the size of the output as an int */
+	if (!IS_ENABLED(CONFIG_GZIP) || zone_size > INT_MAX / 3)
+		return NULL;
+
+	/* The size Linux allows in decompress_record() */
+	dst_size = 3 * zone_size;
+
+	dst = malloc(dst_size);
+	if (!dst) {
+		printf("Cannot allocate %d bytes to decompress a record\n",
+		       dst_size);
+		return NULL;
+	}
+
+	if (zunzip(dst, dst_size, (unsigned char *)src, &out_len, 1, 0) ||
+	    !pstore_is_dump(dst, out_len)) {
+		free(dst);
+		return NULL;
+	}
+
+	*len = out_len;
+
+	return dst;
+}
+
 /**
  * pstore_set() - Initialize PStore settings from command line arguments
  * @cmdtp: Command data struct pointer
@@ -338,8 +432,8 @@ static int pstore_display(struct cmd_tbl *cmdtp, int flag,  int argc,
 	int type = PSTORE_TYPE_ALL;
 	struct pstore_zones zones;
 	phys_addr_t ptr;
-	char *buffer;
-	u32 size;
+	char *buffer, *unzipped;
+	u32 size, unzipped_len;
 	int header_len = 0;
 	bool compressed;
 
@@ -399,13 +493,22 @@ static int pstore_display(struct cmd_tbl *cmdtp, int flag,  int argc,
 				continue;
 			}
 
-			if (compressed) {
+			if (!compressed) {
+				pstore_print_buffer("Dump", buffer + header_len,
+						    size - header_len);
+				continue;
+			}
+
+			unzipped = pstore_unzip(buffer + header_len,
+						size - header_len,
+						zones.dump.size, &unzipped_len);
+			if (!unzipped) {
 				printf("Compressed buffer, display not available\n");
 				continue;
 			}
 
-			pstore_print_buffer("Dump", buffer + header_len,
-					    size - header_len);
+			pstore_print_buffer("Dump", unzipped, unzipped_len);
+			free(unzipped);
 		}
 	}
 
@@ -459,11 +562,11 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 {
 	struct pstore_zones zones;
 	phys_addr_t ptr, ptr_end;
-	char *buffer;
+	char *buffer, *data, *unzipped;
 	char *save_argv[6];
 	char addr[19], length[19];
 	char path[256];
-	u32 size;
+	u32 size, len, unzipped_len;
 	unsigned int index;
 	int header_len = 0;
 	bool compressed;
@@ -509,11 +612,25 @@ static int pstore_save(struct cmd_tbl *cmdtp, int flag,  int argc,
 			continue;
 		}
 
-		sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(buffer + header_len));
-		sprintf(length, "0x%X", size - header_len);
+		data = buffer + header_len;
+		len = size - header_len;
+		unzipped = NULL;
+		if (compressed) {
+			unzipped = pstore_unzip(data, len, zones.dump.size,
+						&unzipped_len);
+			if (unzipped) {
+				data = unzipped;
+				len = unzipped_len;
+			}
+		}
+
+		/* As Linux, keep the suffix for a record still compressed */
+		sprintf(addr, "0x%08lx", (ulong)map_to_sysmem(data));
+		sprintf(length, "0x%X", len);
 		snprintf(path, sizeof(path), "%s/dmesg-ramoops-%u%s", argv[3],
-			 index, compressed ? ".enc.z" : "");
+			 index, compressed && !unzipped ? ".enc.z" : "");
 		do_save(cmdtp, flag, 6, save_argv, FS_TYPE_ANY);
+		free(unzipped);
 		index++;
 	}
 
diff --git a/doc/usage/cmd/pstore.rst b/doc/usage/cmd/pstore.rst
index b8e2a4784..1f7568a0c 100644
--- a/doc/usage/cmd/pstore.rst
+++ b/doc/usage/cmd/pstore.rst
@@ -94,3 +94,12 @@ Or saved to an existing directory in an Ext2 or Ext4 partition, e.g. on root
 directory of 1st partition of the 2nd MMC::
 
     => pstore save mmc 1:1 /
+
+Linux can compress the 'dump' records (Linux config option PSTORE_COMPRESS).
+If U-Boot is built with GZIP, 'pstore display' and 'pstore save' decompress a
+record that holds deflate data without a header, which Linux 6.6 and later
+always write. Older kernels can use other formats, which the record does not
+name. If a record does not decompress to a dump, 'pstore display' prints
+'Compressed buffer, display not available' instead, and 'pstore save' saves the
+record as it is, with the suffix '.enc.z'. Both can also print an error from
+the decompression.
diff --git a/test/py/tests/test_pstore.py b/test/py/tests/test_pstore.py
index 1105a9622..4a9b6a771 100644
--- a/test/py/tests/test_pstore.py
+++ b/test/py/tests/test_pstore.py
@@ -8,6 +8,7 @@ import os
 import tempfile
 import shutil
 import struct
+import zlib
 
 PSTORE_ADDR=0x3000000
 PSTORE_LENGTH=0x100000
@@ -296,6 +297,67 @@ def test_pstore_rounded_sizes(ubman):
         # Restore the default record sizes
         ubman.restart_uboot()
 
+@pytest.mark.buildconfigspec('cmd_pstore')
+@pytest.mark.buildconfigspec('gzip')
+def test_pstore_compressed_dump(ubman):
+    """Test that pstore decompresses a compressed dump record."""
+
+    def deflate(data):
+        """Compress as Linux does: deflate without a header"""
+        zobj = zlib.compressobj(wbits=-15)
+        return zobj.compress(data) + zobj.flush()
+
+    # Larger than the dump zone of 0x1000, as Linux compresses up to
+    # 100 / 60 times the zone size
+    text = b'Panic#1 Part1\n' + b''.join(
+        b'<0>[%5d.000000] line %d of the oops\n' % (i, i)
+        for i in range(160)) + b'end of dump 0\n'
+    zipped = deflate(text)
+    records = [
+        b'====1.0-C\n' + zipped,
+        # Another format, which deflate cannot decompress
+        b'====2.0-C\n' + b'\xff' * 64,
+        # Deflate data that is not a dump, as another format can inflate
+        b'====3.0-C\n' + deflate(b'not a dump\n'),
+        b'====3.1-C\n' + deflate(b'Panic# Part1\n'),
+        b'====3.2-C\n' + deflate(b'Panic#1 Partx\n'),
+        b'====3.3-C\n' + deflate(b'Panic#1 Part1'),
+        # A cut stream
+        b'====4.0-C\n' + zipped[:len(zipped) // 2],
+        # Larger than three times the zone size once decompressed
+        b'====5.0-C\n' + deflate(b'Panic#5 Part1\n' + b'x' * 0x3000),
+    ]
+
+    ubman.run_command('')
+    try:
+        ubman.run_command_list([
+            'mw.b 0x%x 0 0x%x' % (PSTORE_ADDR, PSTORE_LENGTH),
+            'pstore set 0x%x 0x%x 0x1000 0x1000 0x1000 0x1000' %
+            (PSTORE_ADDR, PSTORE_LENGTH)])
+        for i, record in enumerate(records):
+            write_record(ubman, PSTORE_ADDR + i * 0x1000, PSTORE_SIG, record)
+
+        response = ubman.run_command('pstore display dump 0')
+        assert('end of dump 0' in response)
+        assert('display not available' not in response)
+        for i in range(1, len(records)):
+            response = ubman.run_command('pstore display dump %d' % i)
+            assert('Compressed buffer, display not available' in response)
+            assert('****' not in response)
+
+        with tempfile.TemporaryDirectory() as outdir:
+            ubman.run_command('pstore save hostfs - %s' % (outdir))
+            with open('%s/dmesg-ramoops-0' % (outdir), 'rb') as f:
+                assert(f.read() == text)
+            assert(not os.path.exists('%s/dmesg-ramoops-0.enc.z' % (outdir)))
+            for i in range(1, len(records)):
+                with open('%s/dmesg-ramoops-%d.enc.z' % (outdir, i),
+                          'rb') as f:
+                    assert(f.read() == records[i][records[i].index(b'\n') + 1:])
+    finally:
+        # Restore the default record sizes
+        ubman.restart_uboot()
+
 @pytest.mark.buildconfigspec('cmd_pstore')
 def test_pstore_zone_order(ubman):
     """Test that pstore finds the ftrace and user zones in both orders."""

-- 
2.55.0

