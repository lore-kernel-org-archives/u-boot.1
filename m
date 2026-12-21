Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF549606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 02:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eVGKxSoW;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=n1gBqDbx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C893640555;
	Mon, 21 Dec 2026 02:54:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qUM-67NeXeqp; Mon, 21 Dec 2026 02:54:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0FE2140515
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797821678;
	b=GZYz+Ac27bfEtjvwh6pZoNphKwsROA0mED/FV0DTl6Ts1VyfJ5D1k4tzLORJlHDqCg+o
	 asvDX4FpLFWJKdV3PI7cYlvIfFZU/xJ5RnglvzAYpWlYWu48X0R7OIqjOP94/+s5SiDgQ
	 9Dr//wCAxBEGZUicj6LAs9b3/BTrm5ID0oqC3JRgecYkAsR0cIapuo0VBsNds/d0g7x9a
	 72YgY2ME998NKA6LSqS9vGQugWzrhlavwJ7CExPHMgMxccdrm2Hj4lmUTB7ARFADpxymu
	 ZnX94AbIVtl0lQfmd/ctHNOQcgO0rHf+TqFdk7y62w6JliH+LJu5mFl6i4B130vkLjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797821678;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Mailman-Approved-At:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FWq0uln2oCGz4D3J/jAZQeKXO7Tx0eIVAkAD4N1qghI=;
	b=XDL8ludZb1EbKVjHn8Ih3tdEunBEZw8rKporGicRbQbKDBBF6L+1SK6UPFJmXH9OCnA3
	 rs1QnEqSh5wQOSzCXlaAp4XNNb6xfhWalmDbNAE0p5sJC2QySBp3FvM+MswUCCeEG3ZKa
	 CmCsAvnNaMs9jF8iRs8De07Dupp8kZuBwCullFmwPdomaC9+Xt06JZyn5eXSdv8wguTf0
	 ZIaD/eOSeZ17Jn5kIhm1Tk6MAvSP9430CPZg38HfAMj6ytURPfy84v9AembWusP3wIPyg
	 pAoU2SYKx45gKi4qvz87xvUf/2sclNyCcivmM7moAcCOfP9QLUf8SBUNPK/myQW1WnQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797821678;
	bh=FWq0uln2oCGz4D3J/jAZQeKXO7Tx0eIVAkAD4N1qghI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eVGKxSoWEwlTS9/2MsvibEofySjWyxUV2me0RbIEh1wNeZHjYZuclfC3QlQIWfFbC
	 KFK6kykDwtSyIANUMz7/euEx3PKD7BrRjAU8dvUCQ9DzZRWc882JypaeKJ9Lm3vm2G
	 OcNhGdRlDGjDjLmWy6OqJB4w/zFvBg2Xwg7fpQRtk1t7DByEDae1L6r4l7/XeTleFs
	 r68bHlVZzUVw6nEO+63zBsdl3xwT2Fer+hUTkHR/d40oB8rm0kk+k8I4EXkWG78z8O
	 vUTftkBKi1TFrXQiZEpFqiZgKnfONsGNzCkfOvmzDeGeIiz0X1jW1isYiTD51u2cHd
	 0DxG2IhBEVCqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FE2140515;
	Mon, 21 Dec 2026 02:54:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 63D4F9DF
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 49CEF80C67
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xw8sztXUJP8n for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 54C3280D5C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.122
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.122;
 helo=smtp-relay-internal-0.canonical.com;
 envelope-from=aristo.chen@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=n1gBqDbx
Received: from smtp-relay-internal-0.canonical.com
 (smtp-relay-internal-0.canonical.com [185.125.188.122])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 54C3280D5C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:46 +0000 (UTC)
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 7982F3F5F1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 02:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1797821024;
 bh=FWq0uln2oCGz4D3J/jAZQeKXO7Tx0eIVAkAD4N1qghI=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=n1gBqDbxnRFQuxbBCQGl16Lh7hOJmRdR9sNhTrS50g2f1yk3kiFih92el6xD/rRVa
 06LNIInmLU4AsS2iM9qr9BJyvURNHrzKg1AmmqLuICzmeZfGokuF1pJHfYV2hAcjEi
 FNxSqNrZQ5d7XMpK+t8kFla7tdGwmsu5KJoNT0HfBoB7FXmy32nljasHVNl8vLPNhm
 Z/fgwQUITmBWhXdDU4Rk9WeeEpnN7IeexmSXCU2dfMi0Qhk5uan7Pvc73Ks7DHaGS5
 KSgpzCoaahkvPCMR0SnsW+Jz2364a9es5vWVNhFMpGd9sjYke4K7m/sY1tqhp2Q1NC
 AdfjdlVX5HEpW1RgtdF/LGQLO0jL2gQgP98dnDN5I4dXZQ1TtreC894HqexeCm5yA0
 7snwFzzXsbVErbDt/3jlxio33oSWCOrDLG7CV0H7v4kmk4dMueLGMzLrwSBFPPNfFk
 y7H6/YGqlT0182/4tDxpGyYbha6iWpo2Ez8EX6gC4YIP5r1dxJj/jKhYBFFa+/9yxy
 mrpQMtpSNW/ic2DPcXATIW31YyW3Yz4R7I/8Wu5miN8y7BlXXBpk8a2a5cLkLT0wTG
 TIJ0GMtdj8hfSOaSIS40BGK/qJ3AePFP+q27/ZIla51bVWcHEcExH5t51ICT2NOSY/
 t+zVSk7rraNN990qbXxnlknI=
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b5361fb600so3475360a91.1
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 18:43:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797821023; x=1798425823;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FWq0uln2oCGz4D3J/jAZQeKXO7Tx0eIVAkAD4N1qghI=;
 b=2red7S+oOr8s/DfrN02UJgTNwBsZVStvGsac4QkiSC69quEcmhXsxIfsCuarI0w2yZ
 OsfuuivOjlFDmAQXVi+sJ6opZjgWMFshJNw0hs2ER5z0cksjWs8bm7fnmbKmkmKYLDsw
 qd3ZwcsbXnCgRYnx8Ldhp0NPaOJVBohiIVuhI2Kzzl/7xUmNKTLeyCbKq4HxCA7Px4qL
 ADubNgOBXsYZjjs4BEAyBfARTDKP2sDbJuKLopCcg9rFQo8b44qb1JOOKPxWmqFPhxE4
 McpFwtwZiQLCK6nl1qg4mH10J+RkIXONkA2nWDuQvBShMuDwWIiiQElsHHr5OP4lqFko
 31+Q==
X-Gm-Message-State: AB4q+uEEzmXGQ9b4Ho/JRGFF3/1VYwOA/0RVhkFPaVM6vNhEwu6D9Otl
 ChMqN03zkVneVq4+GtQx85AcxH7crG6vSe/cupyUSV6CU8UaTcA/Y3OXXrAAtf0LLTYMWmnF90H
 X2UWu2IKb9avXKZImnmLkIwOr4giBymA3FP9jVu6SsohhMMx8OQkF4PuMnYelZH4p7NNlzGIj7S
 eN8CtEKuUfQ+uzm/eR4w==
X-Gm-Gg: AZFdTZdOjjLa/DPUxndy+i9u6MNlW9jh0Qi/ElQcPWW7ZhdqFdHGa3bEypaX9vtVnJ3
 kGcywFEkrU+RExaV9BZQQeALfRZWU66g8drUnhOA3//qJHY9jiEkLJUf/xb+3WzQ7ctYa2b/55V
 KTscW9na8Ona7iWJ8tzlseZ7TiOu+ncmHoucPicS4sJGfSFBx9DxeZzEFwN9Tc1HdmM/T6RC+2M
 +PTqTFSjefX//BFNIvwLDnJlv1WAlxG6n2iYlF5ft2DE42CSuh6DaXiWu24jI1wRtC4j858jN4y
 JpmUYvwxCt8CxaYAlOaW993wRLlEPNTLwk/CrnIgDlMshxCfgGUtUZdJ6PbulU+n6QW08nEcMzp
 5T6oPUXZhyixoJ2UtQLhX6b9FLqB0YVWdQsr910ejyBbf94x0KVN+QdBQ40PF6T03RQURLF+07s
 nZrRc6tWcOy4DpDrvc7EJxcvrgq2C7e1L6Iu81kdpI+rdLH4WobB7bvJHc3otE7r/mcDvd8Y4=
X-Received: by 2002:a17:90b:52d0:b0:3bb:98cc:b823 with SMTP id
 98e67ed59e1d1-3bb98ccb95amr199020a91.38.1797821022857; 
 Sun, 20 Dec 2026 18:43:42 -0800 (PST)
X-Received: by 2002:a17:90b:52d0:b0:3bb:98cc:b823 with SMTP id
 98e67ed59e1d1-3bb98ccb95amr199007a91.38.1797821022470; 
 Sun, 20 Dec 2026 18:43:42 -0800 (PST)
Received: from noble-uboot.lxd
 (2001-b011-3808-d077-065b-a9e2-1ed2-5839.dynamic-ip6.hinet.net.
 [2001:b011:3808:d077:65b:a9e2:1ed2:5839])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9edd7ac03sm3594912a91.1.2026.12.20.18.43.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 18:43:42 -0800 (PST)
From: Aristo Chen <aristo.chen@canonical.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Piotr Kubik <piotr@kubik.pl>,
 Aristo Chen <aristo.chen@canonical.com>
Subject: [PATCH v2 2/4] test: pstore: check the names of the saved dump records
Date: Mon, 21 Dec 2026 02:39:33 +0000
Message-ID: <20261221024043.75144-3-aristo.chen@canonical.com>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a test that saves the records of dump zones 0 and 2, with an empty
record in zone 1, as Linux leaves one when the file of a record is
deleted, and checks that the files are named after their zones.

Signed-off-by: Aristo Chen <aristo.chen@canonical.com>
---
v2: no change

 test/py/tests/test_pstore.py | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/test/py/tests/test_pstore.py b/test/py/tests/test_pstore.py
index 8473b7ff625..3fb262253ef 100644
--- a/test/py/tests/test_pstore.py
+++ b/test/py/tests/test_pstore.py
@@ -355,3 +355,27 @@ def test_pstore_zone_order(ubman):
     finally:
         # Restore the default record sizes
         ubman.restart_uboot()
+
+@pytest.mark.buildconfigspec('cmd_pstore')
+def test_pstore_save_zone_numbers(ubman):
+    """Test that pstore save names the dump records after their zone."""
+
+    ubman.run_command('')
+    ubman.run_command_list([
+        'mw.b 0x%x 0 0x%x' % (PSTORE_ADDR, PSTORE_LENGTH),
+        'pstore set 0x%x 0x%x' % (PSTORE_ADDR, PSTORE_LENGTH)])
+    write_record(ubman, PSTORE_ADDR, PSTORE_SIG, b'====1.0-D\nzone 0\n')
+    # Linux leaves an empty record in the zone of a file that it deletes
+    write_record(ubman, PSTORE_ADDR + 0x1000, PSTORE_SIG, b'')
+    write_record(ubman, PSTORE_ADDR + 0x2000, PSTORE_SIG,
+                 b'====2.0-D\nzone 2\n')
+
+    response = ubman.run_command('pstore display dump 2')
+    assert('zone 2' in response)
+
+    with tempfile.TemporaryDirectory() as outdir:
+        ubman.run_command('pstore save hostfs - %s' % (outdir))
+        assert(sorted(os.listdir(outdir)) ==
+               ['dmesg-ramoops-0', 'dmesg-ramoops-2'])
+        with open('%s/dmesg-ramoops-2' % (outdir), 'rb') as f:
+            assert(f.read() == b'zone 2\n')
-- 
2.43.0

