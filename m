Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E84606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 13:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JzZ3vyo8;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gcKZznhF
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53A01606A6;
	Wed, 30 Dec 2026 13:48:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G1sjIQ4FRCG8; Wed, 30 Dec 2026 13:48:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 55688606CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798638518;
	b=VjfxuOzHFExJ0Nsf1nkz+mqC2Ic03OSKi6pvfOLIdOhOGmHiodn9TTvlgrGqguJMF5sC
	 KcMMok0bgTOqH90rpayay3mtHgnKVMfxDzEt9cM3GRukBzr55wyPF/ZbCqcOzm8xwyl6i
	 J269j6PcGX0hT/+yUzJgKjMKWhv9PvON7N9NkQtXoqePp1HeHhzGQ6AS/mcgIHzlloMrS
	 IWlG0aE1bzB57b7JPmnRBkV2PeMahx5WRNsjYFJMQs+hHRadVZHuG7waY62g2AMZde/ax
	 TYPJJxja9PXpIx04+PjlgDm5fZLQqwVAVQDOtVPeCItA1wz6Yk0qFBy1sctSvkhPt/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798638518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=z5Eb97RFZoABPSsDRhdUxv/FM10ioGdptyd9YViRifs=;
	b=VP6s0uV+AbPMqPtGNWbmSxN1hx3S1u+H4DrCh7uwCDRJjq4WnXJQfyFwaj90HDshtFFy
	 c4ijMoJjL7HE65/HJLo6OXUDFNl6QmJ6nqu559ntC6auGVWXHUoXH5lx6um2BrV2UEcxY
	 nZo9UScq2AE2wWHoLpCX9oozCl9Nlk3oGuEAMtIsg/AOSmhpdcn0BxpiWh1E2fM7WOqA3
	 xFpd0PLH5wosJnXTMVgCP8SOUbzwTA6Cb3so6r+CJcOIaJF97IO4x6ETLBtdn5CI8feiA
	 0OwrJoI6zHUVWTY58mGj9n4XRhKTXHDi1O5VU0fq2x9SlgKDflfTb4aB3XoD66Bv/FQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798638518;
	bh=z5Eb97RFZoABPSsDRhdUxv/FM10ioGdptyd9YViRifs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JzZ3vyo81B0PqN2GBzBB898h4aJLkgq0I7K+SNcy58AOjTsgOz9AML3jdugiaU8q6
	 tRvJeyDa+25pft/AIE5gpd8184PgxRGqTVswHue6jU23cNeIk4aeFVDn/2vCpGk4Pe
	 m/8JPtfflEsjg8aae88PskqnHbMqGMZBnhhpXjSY3QjMcvDaNYPwVV5pTqMXNQcKDB
	 +Dl46ClNS3I4mx6ZXYeMz2r8pYQhOplwj8UHThbxIWiBrcoGRw9rNsoOVpZrxvivbK
	 jWJULPsIydoUNrfGQmihXWO8OyNWKvvTX/FGGkH/uJ44PazTv8c+Dn5q7fawt9mqV7
	 t2hp4B3xzY+1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55688606CB;
	Wed, 30 Dec 2026 13:48:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E554F3F3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CBE1080881
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56NUCFasbK87 for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 04:57:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EBF4B80879
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.123
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.123;
 helo=smtp-relay-internal-1.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=gcKZznhF
Received: from smtp-relay-internal-1.canonical.com
 (smtp-relay-internal-1.canonical.com [185.125.188.123])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBF4B80879
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:36 +0000 (UTC)
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B56C13F7BB
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 04:57:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798606654;
 bh=z5Eb97RFZoABPSsDRhdUxv/FM10ioGdptyd9YViRifs=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=gcKZznhFDvHpS2TRl2m4hGoYhA4YPY3glNDJMe7MVKAilVXNcOqDR+BSgbDP9x2zS
 UxkEIA81qFVVcqpJTm+X/P1U8ivkbjgu6WtyUYZCr0z65cBsJ+daTYWsTwtr7WuEA2
 uH2THIa7YdkXd8JMM2IPjdaJyY4Z3/3/cIPSNuYwnxqKRFyVw+/VnbDcR6y3Ve6wVh
 rwsQ4eA4qhGTFJs7y96M3ofN4kU5Ipa+y+RsXmq98pJ+hq95HPcBqbLpnMtt5xKdkH
 5U2qbzGPkA1x9Nbb2De5inZQVhI+20V1sSSKgwIzz0P8fuKc8VLL0gnuqbe0IwnbOF
 2nwddVp7fon51Dda1iuPZkv+wVAb6vYRHit54Ur06QE0NXe4rfuQVXesE1O+cfEOGA
 dqOV3n6D230Ei1g9yv4svr/N+JMsp0evdNVo2Rau17Eih1hDCx8a4ER191sN9FaIEq
 Irjh4JNq6jauGqb6+k2p7Cd6B0zu/LXGtHXjW68sQ+39hk56jlaYA+P0vUIP1WLAiG
 As2iLuJTxoruPbMwzgR2MVuGicBAjg4Jdq4MNd5Ng6fY2wyC+KLRrTDpiLceLkaCKK
 pEWSrm86BzYJCI+iRi6Hp+2BgsG8V8hDAT3YC8gI7FYadGhIDqiglos9gPcE6nK4lD
 TporPaOuoiJC+wE5hbyBpOqY=
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8b930598cf0so9004923b3a.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 20:57:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798606653; x=1799211453;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z5Eb97RFZoABPSsDRhdUxv/FM10ioGdptyd9YViRifs=;
 b=j4NeEcwMq97J2kkeavmYsccbtFQs4/9mFEeJsk5wCN7PQEnMp8QIL1zVF2boUdsGv6
 LiY9unyLza1bkSBHMl9HjHt1fvj4Es+xNClu8AsFTA+84acoeOhtWNEs2lPeskOm6v1m
 Pe5cBbJiYLKZjCECyYbeVmmy+QjYdlMzmNwvjzt6JWRcr3jtweF2YZOMj5SLvZ4rL0nF
 7nI5MKOlHPrHOpOyj2nMCOQTNTdyBROqoGQQ1XdPutloGmuVEA3Vi5DbLmEiuYepLsMd
 1rqmv+PpzWiJw2kkHRT5pQWsCsMRqODExel7gA9A2b+uWNnw96zu9Tvn+1l+c3Wq06+I
 XhBw==
X-Gm-Message-State: AB4q+uHVlTgXlS/VU4HR8KtTjIP0iBa7B+hhke3YKAt8GbxLyyGl1Xoz
 4v7/t6OaF6h22ySdPwBelc/jqFliBtri452zw/pSF6gr/QuW1PLYIzHwqgVZaerHLHVMOBdMy1p
 CIohFi0TdIz3ObvF+nYh8U8dFQt2LT6NzF6OkHq0tG8jxI3Ug0mVMIazft/UQ9NlwggCcsTYXZV
 ECAfIU+aC9r3im3TrWfw==
X-Gm-Gg: AZFdTZelzSSuaoUw8j2e1lfBTdqh8wR1olYGGxJgT2IXP1OYO/Bu8wUR9cK0+MDCc3w
 oLGHEjgifedbOLDzq6wAMqG6sWeW8LyAl4YAfxM1S3vO1HZc9SXWWr8y8tuUAOKD9bE0y4o8UbL
 B6xgQcJy66xV7qNqXfBbtzX5K8aMIHlDU+ulakK+EO9UfSSuaNx+PQHNBrDBfVk7y88UDygKbeI
 cRMGWPciB6CPetIdiAzibVYfb2Zh2+SGQbbUpldD+1ZYpG50THdev+PXRQ53BBDdJHYwTQicuIc
 6wSX3J4RLTUYf4C5+jY5gLltjYiFD9JrG4LhY/fnZBF3GyxIXjVxSUk5OsrWkLPMW9BHkhNLpGl
 OLbnANU3IBbiCm6bniAaYyhiGitezvJ8eU8mfnr38m+5nVHBwmBD2xAXivAR6j3+A7g1Cmc3etY
 lYW81K9HAeL4N9fGX5t/mofPkIdTXfaWohKOIWUi1DvzRtsALzoTrHqXOFAEWhu57YLP/XfSYn/
 TxlOQqEgCY5pf10hqQ=
X-Received: by 2002:a05:6a00:1790:b0:8e2:5976:3e47 with SMTP id
 d2e1a72fcca58-8f274c6bbeemr20509321b3a.11.1798606653239; 
 Tue, 29 Dec 2026 20:57:33 -0800 (PST)
X-Received: by 2002:a05:6a00:1790:b0:8e2:5976:3e47 with SMTP id
 d2e1a72fcca58-8f274c6bbeemr20509313b3a.11.1798606652895; 
 Tue, 29 Dec 2026 20:57:32 -0800 (PST)
Received: from noble-uboot.tail872496.ts.net
 (2001-b011-3808-dee5-288a-331c-9741-5a56.dynamic-ip6.hinet.net.
 [2001:b011:3808:dee5:288a:331c:9741:5a56])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f246264551sm23611832b3a.30.2026.12.29.20.57.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 20:57:32 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Sughosh Ganu <sughosh.ganu@arm.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Marek Vasut <marek.vasut@mailbox.org>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v1 2/2] test: fit: check that the kernel_noload buffer
 respects bootm_size
Date: Wed, 30 Dec 2026 04:03:02 +0000
Message-ID: <20261230045501.1529384-3-aristo.chen@canonical.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230045501.1529384-1-aristo.chen@canonical.com>
References: <20261230045501.1529384-1-aristo.chen@canonical.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 13:48:30 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Set bootm_low and bootm_size to a window in the middle of the sandbox RAM
and check that bootm decompresses a kernel_noload kernel inside it.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
 test/py/tests/test_fit.py | 41 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/test/py/tests/test_fit.py b/test/py/tests/test_fit.py
index 0edf875a9e1..35896fd33f4 100755
--- a/test/py/tests/test_fit.py
+++ b/test/py/tests/test_fit.py
@@ -4,6 +4,7 @@
 """Sanity check of the FIT handling in U-Boot"""
 
 import os
+import re
 import struct
 
 import pytest
@@ -844,3 +845,43 @@ class TestFitImage:
         assert 'Image too large' not in text, (
             "'bootm loados' rejected a kernel_noload image whose decompressed "
             'size matches its buffer exactly: %s' % text)
+
+    @pytest.mark.buildconfigspec('gzip')
+    def test_fit_kernel_noload_decomp_window(self, ubman, fsetup):
+        """Test that the kernel is decompressed inside the bootm window
+
+        bootm_low and bootm_size restrict the memory that bootm may use. The
+        buffer for a compressed 'kernel_noload' kernel has to respect them
+        too, even if there is free memory above the window.
+        """
+        decomp_size = 1 << 20
+        kernel = fit_util.make_fname(ubman, 'test-noload-kernel-window.bin')
+        with open(kernel, 'wb') as fd:
+            fd.write(b'\0' * decomp_size)
+        kernel_gz = self.make_compressed(ubman, kernel)
+
+        fit = fit_util.make_fit(ubman, fsetup['mkimage'], NOLOAD_ITS,
+                                {'kernel': kernel_gz, 'compression': 'gzip'},
+                                basename='test-noload-window.fit')
+        fit_addr = fsetup['fit_addr']
+        low = 0x2000000
+        size = 0x2000000
+
+        try:
+            output = ubman.run_command_list([
+                'setenv bootm_low %x' % low,
+                'setenv bootm_size %x' % size,
+                'host load hostfs 0 %x %s' % (fit_addr, fit),
+                'bootm start %x' % fit_addr,
+                'bootm loados',
+            ])
+        finally:
+            ubman.run_command_list(['setenv bootm_low', 'setenv bootm_size'])
+
+        text = '\n'.join(output)
+        match = re.search(r'Uncompressing Kernel Image .* to ([0-9a-f]+)', text)
+        assert match, 'bootm did not decompress the kernel: %s' % text
+        load = int(match.group(1), 16)
+        assert low <= load and load + decomp_size <= low + size, (
+            'Kernel decompressed to %#x, outside the bootm window %#x-%#x'
+            % (load, low, low + size))
-- 
2.43.0

