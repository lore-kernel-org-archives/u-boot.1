Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F0A606A680
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=msXqhsjg;
	dkim=pass (2048-bit key, unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=ZmOiyA90
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C71882191;
	Thu, 17 Dec 2026 17:40:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YOk8nWmo_MVN; Thu, 17 Dec 2026 17:40:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 92A3382167
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797529257;
	b=O17eCfCGZbif63R/yu6ul4BihKQybz+pI93RvnsQkJmB9XsHRoxw5pidYMldnzZcL2w2
	 ne/dygH7oOm+qT+sbhWEcvVa4BOLdHzh6vXwCSeYYujL2tOFl3k6elVohnEdzDQnfFEUS
	 Ct2RS+LJEzl3zknC1/PK9AyEQXRuy6rx89JtdwJPogSsvmudCPMvahZzsSqdF2Ehr42UK
	 WVBw7svbd4xDvJnMsOtJTAceIBbxPuB2zWk7TF4cKjNHu7qi+cE/2et0qWL1XFOyEYmkd
	 CZyJKfU3q21yh7UFVgJPG6WBm8rOVOwYkm9PpW8K/KEdbykuksnLJQXAm+qbVjqH7Rw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797529257;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Infomaniak-Routing:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=0QlsOL+h2614xl9WX2Bt4iJIobQ6PvrMXu9V6tW+s4c=;
	b=VlnLab9/XgAnZDBoCvQgYYuB+5HLc7FPXObXWGOX4ydB2vnnpSBmZbNGCRAoI4oA5qHF
	 kyI5Ylt0Wk6/wVjlRm2z2iER7jj1BAuKXrFY+nCq+X/7tuboVwQVx4f3goe5GE8zlodCh
	 1zdWSfFGKC21nONUrz7WaVMN8RkvoiozoMscGrjF4BDnhP+heVc8Nd2K7Ri3K//DP2Lvu
	 W3eys+Q1cOnN3j14t3lC1agoftPTthCYG/aXOAAIS0jK15/CSopHG/oXdhr0xupuIVbKx
	 2HZd24BlU5Vo1ivTDpdyVSknsW6kI78RgH0Zv0xwmiHS2UT2PhEzZzM68UJ6FiwUc1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=0leil.net;
	dkim=pass header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256 header.s=20231125 header.b=ZmOiyA90;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797529257;
	bh=0QlsOL+h2614xl9WX2Bt4iJIobQ6PvrMXu9V6tW+s4c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=msXqhsjgwflxzxJCI521WyD/+o5Zizf8/9HRWWgDKWJv+YWhyXpb1FVWETPrectif
	 0rnj7x/pSQjrDt24rMkx06F+Q6qDizkPHkaGndWmNz2kIS58X1MsMdexTgqcrFrFQR
	 /H1nnLsC7wmy2fW7yVtPasNqPl35QCjtdkZcmrmEe1/ValzT6EudRtjhcpy8NXfDzh
	 l6JEZdccEedQz082bMLicOoL0gt8GJJ+rpzBhLMMzitm+MgWMr10rgo1uPwV0oUhNK
	 N+APkZUFyLYPvxMZRoypAyM4hQ3QWlJYVDAGVlvkAKDixjyCTPSnzjxHQVsewaRqDI
	 26aewHBRFJ91w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92A3382167;
	Thu, 17 Dec 2026 17:40:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E5FC7D3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CC0CC8217F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yFlCU0Jj660n for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 17:40:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5287782024
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=83.166.143.171
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=83.166.143.171;
 helo=smtp-8fab.mail.infomaniak.ch; envelope-from=foss+uboot@0leil.net;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=0leil.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=0leil.net header.i=@0leil.net header.a=rsa-sha256
 header.s=20231125 header.b=ZmOiyA90
Received: from smtp-8fab.mail.infomaniak.ch (smtp-8fab.mail.infomaniak.ch
 [83.166.143.171])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5287782024
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 17:40:53 +0000 (UTC)
Received: from smtp-3-0000.mail.infomaniak.ch (smtp-3-0000.mail.infomaniak.ch
 [10.4.36.107])
 by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jqykB5B3sz1xhM;
 Thu, 17 Dec 2026 18:40:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=0leil.net;
 s=20231125; t=1797529250;
 bh=0QlsOL+h2614xl9WX2Bt4iJIobQ6PvrMXu9V6tW+s4c=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
 b=ZmOiyA90dzGZDewAEwed3bZBrPNxaIXsfePslCwX9QFaN6kwSwTJUayTm0Fg0ZI2m
 SEOTluatK2qXsyK9jijemlTuzh8lo1QB8uMoDuR+ztmveHV2xjamswd83UXjwVB2r+
 rU6ZFpQUiDVhA537sRMCQXSW38AggYKifuXL08dCq2WwEatce35JDSPBZ13HTYIFfl
 JWkavoWsb6rIWxe0mGDnhLSGclrGvPGXxEKvYNgvb3lqBh8U6aIISQ89gEXVQtMpjr
 P6mmTkGrok9ntbTw7r6KJr8pVhCV/tJEsQ3v/oEAha03DfXaiNMthc9nKCJmvrBBB/
 iIIrGvnTv4n9g==
Received: from unknown by smtp-3-0000.mail.infomaniak.ch (Postfix) with ESMTPA
 id 4jqyk91SwGzdgF; Thu, 17 Dec 2026 18:40:49 +0100 (CET)
From: Quentin Schulz <foss+uboot@0leil.net>
Date: Thu, 17 Dec 2026 18:40:26 +0100
Subject: [PATCH next RFC 1/7] binman: test: make a test sign with a path
 with a colon in it
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-openssl-providers-v1-1-c507643fc201@cherry.de>
References: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
In-Reply-To: <20261217-openssl-providers-v1-0-c507643fc201@cherry.de>
To: u-boot@lists.u-boot-project.org
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 Tom Rini <trini@konsulko.com>, James Hilliard <james.hilliard1@gmail.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Eddie Kovsky <ekovsky@redhat.com>, 
 Suraj Kakade <suraj.hanumantkakade@amd.com>, Yao Zi <me@ziyao.cc>, 
 Massimo Pegorer <massimo.pegorer+oss@gmail.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, Greg Malysa <malysagreg@gmail.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>
X-Mailer: b4 0.17-dev
X-Infomaniak-Routing: alpha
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Quentin Schulz <quentin.schulz@cherry.de>

In the next commit, support for OpenSSL providers will be added. It will
be entirely transparent to mkimage whether a provider or local keys must
be used and both will use the OpenSSL STORE API on supported OpenSSL
versions (OpenSSL 3+). The URI passed to the STORE API will be built
based on some criteria, one of which needs to know whether we are using
a provider. In the STORE API, providers are typically identified via the
URI scheme prefix. While the file provider allows to make a URI
explicitly a path (via the file: prefix), the prefix needs to be passed
to OpenSSL, which would break backward compatibility in
mkimage/fdt_add_pubkey with local paths. So, some elaborate guessing
will be made to detect whether the argument is a URI or a simple file
path, by checking for the colon and slash characters and their order of
appearance.

Make one test using local keys use a path with a colon in it, the way
our guess logic in next commit will expect paths with a colon to be
specified. Paths starting with a directory containing a colon
unfortunately cannot be supported. For that corner case, please prefix
your path with "./".

Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
---
 tools/binman/ftest.py | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
index 2e186c50c339..4b1aa69c497e 100644
--- a/tools/binman/ftest.py
+++ b/tools/binman/ftest.py
@@ -8497,13 +8497,13 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
         if not elf.ELF_TOOLS:
             self.skipTest('Python elftools not available')
         data = tools.read_file(self.TestFile("fit/rsa2048.key"))
-        self._MakeInputFile("keys/rsa2048.key", data)
+        self._MakeInputFile("colon:path/rsa2048.key", data)
 
         data = tools.read_file(self.TestFile('fit/rsa2048.crt'))
-        self._MakeInputFile('keys/rsa2048.crt', data)
+        self._MakeInputFile('colon:path/rsa2048.crt', data)
 
         test_subdir = os.path.join(self._indir, TEST_FDT_SUBDIR)
-        keys_subdir = os.path.join(self._indir, "keys")
+        keys_subdir = os.path.join(self._indir, "colon:path")
         entry_args = {
             'of-list': 'test-fdt1',
             'default-dt': 'test-fdt1',

-- 
2.56.1

