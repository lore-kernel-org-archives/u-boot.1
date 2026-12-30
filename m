Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F053606A31F
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 18:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=iZKKvIwW;
	dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MOK1cfU8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B48A3405BB;
	Wed, 30 Dec 2026 18:53:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pdgMPK7AieWz; Wed, 30 Dec 2026 18:53:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DFB9A405B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798656806;
	b=Y5AcQeZieCCxQWE3gvnO7Z1vesiVl9czfYOUnIXW9YUqrCbo0NM0rfRVuyVGIj/7vQcS
	 QxJm4OmJScmkdR9B09Oic6NuCCueN2VAmvTebHnY20Xt1MMklFs7H+TTcMpcTcfwKatrs
	 mVS2ebwZpfGPy9SbIrPKNerdkJfIKjD0X1Ttu4HKRo6U+qX2/wXHawrqeE5EDKY4hizsx
	 zFTq+SzcjfMH9p94bT1vex1xmHFRENzJpDY/YnFqPWVsnAV3XJhWOJlxsGUnyW9ioGXAA
	 qXCSBn1JVMwd1iCq9GRA1e32UK47S3lP7kOhN15ZapINLpwQppvTWI/uDTmMzhHJkTw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798656806;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WVF+qzFoYM9OeYW18CyoTLoQ9qCbDNvJsLleT/7jQis=;
	b=Y+XYmfEnbxCx4+UhwvwcQjxyqJcipa/Yv+9DCihA44D3H82xDJzMojhsX5zc0VncjNoo
	 0Lp0vBGhUS+bJtLycNvHvC01Smdn/4bK7KvTcWve/a03cp3JA/T4X7qczH5V1QTII+fZV
	 hzYi1F9SG6oF+8kZgU2ktpCGbMVxHhTsY9xWgF+prOHzIRrkXckWSaRLvOBFlmUBCkNjg
	 nZ3NlQYMjvdPEcsY3IORjiMm1LMQOtAdU1V9yHRuUY0s/FmIt4jber+7SeGbqdbiFrcEF
	 X72Tw/47BtGypUPvMnPu1L9Lnn1aXBz4Rki1fcpGkgXtKW6WZVAKfqd2J/+S2qpuU7A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=fail header.from=e-labworks.com;
	dkim=pass header.d=e-labworks-com.20260707.gappssmtp.com header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=MOK1cfU8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798656806;
	bh=WVF+qzFoYM9OeYW18CyoTLoQ9qCbDNvJsLleT/7jQis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iZKKvIwWE5qFMLKMFdCRi8JtuWm6Trn9M06eGT+ctDh6GtZQVyqfMfgzEVU7z2M2M
	 6TUILe1J0t+6GgNN2zaPtZ5yK++cri32b7bX1gLfvQhxBld/siBMpUCGqf8MYTYmSO
	 bQ9tOdDVurTCzC/h1iObn3F45cBrjw275s7NW38MZwZI5Uz1gD7wrgofmdIfzogCS7
	 vwkg2Fn9GeTwBAzPMgwvVbz77jTV3CCCu3RfC8ARXsclyOKE7vPKGM3JKMvYx2zjeX
	 /0e60iqb32+i+mdItLf6/HkeMKnQxTWoeExsMbjhmtS3/sRm3abCP4IPRzQyMRpJ6r
	 yfwJtVD1MdvuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DFB9A405B3;
	Wed, 30 Dec 2026 18:53:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 23A38D3
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00B1F4055D
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KGhvree0-OBD for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 18:53:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8A8040587
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1336"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1336; helo=mail-dy1-x1336.google.com;
 envelope-from=sergio.prado@e-labworks.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=fail (p=none dis=none)
 header.from=e-labworks.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=e-labworks-com.20260707.gappssmtp.com
 header.i=@e-labworks-com.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=MOK1cfU8
Received: from mail-dy1-x1336.google.com (mail-dy1-x1336.google.com
 [IPv6:2607:f8b0:4864:20::1336])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E8A8040587
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 18:53:23 +0000 (UTC)
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso8100642eec.0
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 10:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=e-labworks-com.20260707.gappssmtp.com; s=20260707; t=1798656802; x=1799261602;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WVF+qzFoYM9OeYW18CyoTLoQ9qCbDNvJsLleT/7jQis=;
 b=MOK1cfU8F25Sy9DImRIoo6l80vVadVyD60YhmUO+YERG1T613LgNtEMLs0KTI5Dyea
 RvvBuGb/XoHMyiHO7cWr9ySvWy9tQMX6S0FBAr9TCHAfodO2yxpcsMoW6LKysg+UEPrZ
 pu8uko85CiGZRYp2Zl54GVPQIxKuBi6z9Bk1bjJ4klhsB3gXChVUK1QYkJoyHMWhRb+U
 t7qj2wA4UnobcfizTx++tVOAavFKCGa03IGcBtEKktWaYDVJceCwR0KT6Ic7Kq3EOI9J
 QvZAqbVeQrinMv8XoVttK7w86FNv0z/liCjem22foWMcvXoT/v1kPI0DJ9TWmNwOIPAy
 tqsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798656802; x=1799261602;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WVF+qzFoYM9OeYW18CyoTLoQ9qCbDNvJsLleT/7jQis=;
 b=s75qxWNgKUNONUEtjGa4M2bTnXJlW2zc2MUCFJ3lQ4vJFR/9ZhmojGauvKy3MQO7kC
 00z3NjGE0pnw++kvOirqWGlRSljAKyQomcidkviLUGTLTvEGgOuTLIDth/BJpv9iPEvL
 QU9zdyRHlUY6C1vAoESejD6pMdEDbNffjAPsFt3+0zDZGbo29S8Tx+LXGJqYiOEI9HY+
 +UOhO+4/2OUBUgOGGFcIB79YjKdRi9bdiBnn7P1ZLDXcaIyBfBsp84MJhG04lePAYsow
 DCL4aW+inI68yROeUxrXPrlp4/xlrJv/wXq5pAi6RgS1Wc0ZhCcPO0BOWD7mxlTdo1AP
 I4pg==
X-Gm-Message-State: AB4q+uHCH4ZFsC8NmEt90FaGrpFm82VArRXpe6G4fvCFKnkIUkdZY64q
 Ju4Khybq0/pPHxtle4mhrtKRmq/B738X0OOlvIeKRpG4LVN9cNug7dm8D5VD3krQia+wToUBhfS
 WstkU
X-Gm-Gg: AZFdTZddbCB0Hbza6uAp/APhBydp0Y5AI7/kqUsGJjrCmVDvL5KUEeC6Lf7VFQTnTw/
 Gu+W5RZmKmRD0v3XUPsIAMDPLxJElhfv3QnMluHqQNL/ZpO1zprx1V4Bhizhxk0Q4Xbyye6NhNT
 NpoZEr3qJ9XV6b6V7wV2lO/IwpMXnBdhbVycmhQu1w0CTYR/fAhP/hkI1MN1RDwEc73LAsaRu/u
 Y64H2Cwr/dI/O3UQhvwLxH9yYL5Wxd4BMgtkk0W8Hir33PVqVdnBjCwp05uDBM2dNXRgx08dSLE
 XzD08P9vxAJi1twoa/LHupA6iWfRyIe1ZBenvKQbVADR9N0D403rU7y3aU9391KTbvNjy8CJLir
 88YKu/cIOoqktkHv02/G27vzLAdXZe1flRRpzpLiZzVIWsUt+ZLywMi1vi6AfgghO0LtPdHjEE1
 fgxYHoytvcEJ4bouz4KnnAvomcQ+6dtj0Mfm2QhPnhQ2/TG2dGkbTZOh6AbFpqN4EFZM3/KHXHx
 08k4gF2kK25tB3ztrmSSzh1UEid9DmAMNq6+7iZEztnqjdmUH2MnHq7Eq78TgUjtMvrNaY3kCGt
 ySkVOs3fopOsu+2RItV64x6Xh2V5X4OttrtwTc9ekNKkWcRMrDU0Bvzq9PrE7Y/Y80ZOVsar5uS
 lz9WSF+HSGrcZ3uRgKQ==
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id
 5a478bee46e88-38b148089bdmr45962786eec.3.1798656802381; 
 Wed, 30 Dec 2026 10:53:22 -0800 (PST)
Received: from desktop.. ([2804:7f0:6403:d0b7:dc17:2dff:6977:3545])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a393391sm129126950eec.24.2026.12.30.10.53.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 10:53:21 -0800 (PST)
From: Sergio Prado <sergio.prado@e-labworks.com>
To: u-boot@lists.u-boot-project.org
Cc: Sergio Prado <sergio.prado@e-labworks.com>, Tom Rini <trini@konsulko.com>,
 Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rasmus Villemoes <ravi@prevas.dk>, Neha Malcom Francis <n-francis@ti.com>
Subject: [PATCH v7 1/5] binman: x509_cert: document Entry_x509_cert properties
Date: Wed, 30 Dec 2026 15:52:45 -0300
Message-Id: <20261230185249.4128251-2-sergio.prado@e-labworks.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
References: <20261230185249.4128251-1-sergio.prado@e-labworks.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Entry_x509_cert class only listed 'content' in its
'Properties / Entry arguments' section, even though 'keyfile',
'cert-ca', 'cert-revision-int' and 'sw-rev' are also read from the
entry node and passed through to openssl.

Expand the docstring so the binman documentation generated from it
matches the actual behavior of the entry.

No functional change.

Signed-off-by: Sergio Prado <sergio.prado@e-labworks.com>
Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Reviewed-by: Simon Glass <sjg@chromium.org>
---
 tools/binman/etype/x509_cert.py | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/tools/binman/etype/x509_cert.py b/tools/binman/etype/x509_cert.py
index 0d3bc06da1ca..22f29415a615 100644
--- a/tools/binman/etype/x509_cert.py
+++ b/tools/binman/etype/x509_cert.py
@@ -18,7 +18,15 @@ class Entry_x509_cert(Entry_collection):
     """An entry which contains an X509 certificate
 
     Properties / Entry arguments:
-        - content: List of phandles to entries to sign
+        - content: List of phandles to entries to sign.
+        - keyfile: Filename of the PEM key file used to sign the binary.
+        - cert-ca: Common Name (CN) embedded in the certificate. Used when
+            generating a generic x509 certificate.
+        - cert-revision-int: Integer certificate revision number. Used when
+            generating a generic x509 certificate. Defaults to 0.
+        - sw-rev: Software revision number embedded in the certificate by
+            the sysfw/rom variants used by the TI K3 secure boot subclasses.
+            Defaults to 1.
 
     Output files:
         - input.<unique_name> - input file passed to openssl
-- 
2.34.1

