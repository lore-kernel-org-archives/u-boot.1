Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CF1606A327
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=0zGB6QK7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jDTR10mJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EF87460A5D;
	Mon, 14 Dec 2026 16:04:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vET1hurMuKoB; Mon, 14 Dec 2026 16:04:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 95CB560A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264252;
	b=IYu8K/fN1RCJYXFvSxPnUYPpiSXuYaJqlD6paCIYDmL94CwhTs7EDOfzbx+vG1JUMAlm
	 umj5FwvoIDsNa0GcS6hKy2oX0kS3AcdqvuD/7l7XF2QPIP/JXQK8K6NVvWhZ+4kuGiYv9
	 Xophp4gDm7HhXkWA+U2YG3sU4yPm0bA34MVAYmkuxkXCp5LS7d573sJKZ9OS7v5K8e585
	 xRyH9vIWMIdM2MadMopB8LyeLZ5DCmqN/TmsYKpDLaCiO4q2NQ2UnRMQ8vMNEm2o6aVsI
	 2QED+e5g6JJ4wjQzebzdq5doNwGYdBHjeZlEvtgHXMmdBtsh7sfcWL9HBLqadLFQyQA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
	b=jy7YrfXNskUTUKQL00JLp6HboSGlonv9RQsY2nSqbCGU3eAgQLCuIgX+WKnXcaW2c8Zg
	 vBn43pm8dcSh16VpRhYoL+bCiSVZ+cuNLDWTnaKYh+aJoRX+VSxKPfJi6uz2Ko8D28+pI
	 KrfCs6yldZRGsXyD/Zbw4zodwKRHugPTvOUDgXquR6VNXMK9IlYlXkHkzSalF0wB298FQ
	 /dhzi9a6mAXIrSZg2uqTwDymAH9Oz6VPFFZ2EcJTDxOiZYnNmdtotlWLlU6p8mov4Gpy8
	 eeN2Zpe/ngyJ46Nb3EXRlotP4qWy5HU6ltioc5aOP8B5q0zJTLZi7sozCxuU81hLYhA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264252;
	bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0zGB6QK747ynDaNaxVM9OB+swQ/QSRi1Xmc20G5EkoAR4ljHxn9Ppl4Ny88qCBkVY
	 eKJIex1m0zw+tueRLXu1LrJ8nDytJUO4RBhC+Ro1x0C6tu82vxjPwQlU7fPgxBbIBB
	 fjqBzC0hbafXMNAbJd5+aKu95g2qDkqkF7qg7j+iabVMXk1RKpWkz/eQmm349MfCB4
	 0pfarnvrZX2k+Sw/h5q3arauMRaW52yy/PM87TiEVhbIH2xNh8icAKLksuE75J364H
	 j351mhBli163K28TTbGYbsvpLxVUAsnXyRbjjx4pQ/WYu0jKVt6pBMQMtZA3ARbqIa
	 jWCm0th4GmKtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95CB560A45;
	Mon, 14 Dec 2026 16:04:12 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E5F04A35
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D5A9B40563
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a0P-o6E2pm42 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C3244055E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=jDTR10mJ
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7C3244055E
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ac109a8a12so2114658f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264243; x=1797869043;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
 b=jDTR10mJ2XymzpEanF6GpvzlUHHBViFP0CqqyZv3pHCGalOVlRHQ2C75eQ2f+k3x0n
 zpUmskHSNoOPdD32gVtloJVyvEw2oHEs55yM7O+9OFZV+RlLsjQIQ+Jm/7ktaM4vo/4K
 yt3YqJAnNwKHsgLg++ne1+Lxjlyg85nmNyd0fVksHSSfxwnb9FWWJ0g1urqbC1xIxE7M
 8JyyxZfTDVUCfvxTIjwG23Gf7JSu7a9mm9lweXLoQQSego8oBIxU1okfhwu2R00xkNQU
 gZOiAZsBYkQtKvkPs8Bzi336QYz6V8qUIMO6XLYpUTNGjUhgqaW6yfz3OQsty9ZKIJkB
 2mXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264243; x=1797869043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9zZ2ZPqUdJJjb82/ubCsqDlI0CrDQdMc2ea6O6SnfmQ=;
 b=zA45GF9T72aXCNXiffRsK6sLlZPTeZBjcLDa+onCXvbjmJ0i0Uo1vmmdzGV9AGAQpC
 7WD6mXMhQexUef46qXrDIP+C4P+ZWVEDdj/u6sL78TaVogHX29Mx0aHIcWb3FDWNY3yz
 +gVCmxOQqKbNbmATOaltqB5we9CFb1dH/lFRnPTbu7nM36Hnsl7eiHKfbXFHjQYmvd5h
 ir6/7FEUsMOL2r8uD+87b6V3kwPygjwhXOAo5i8oStnTZok5eSRTjES0lCVLq33p5nLI
 WADhwbAQNeL07OQLulS5USlRgRIVOANyT7mTkKHchn/PQke7niU875CP/6vzP7SnOAjw
 jzwQ==
X-Gm-Message-State: AB4q+uFJfcn/hw59h9ey8rnQtA6AfYLOGoCDuvnf3ugTNoo3vUjiyWaX
 Z9JG3FG04v0LkH1XWlcJHYIFlUIIczxp21Lgqjy5ivIvvRp8p72iUqY1LgGaSUiIASU=
X-Gm-Gg: AZFdTZdmVBIJaqDnAV7EKYZ8yCTT7Nn4lOVU2ZFIgkHAjVA843FJGjIBJlYGmoSvSvE
 Ikyds6JYH0rDZQuMmngRun8c0kdIfSDVsGDgKIE0LmwuKymTr9E/ZR4vAy4t/AKroARcFelpGNg
 ZEkwPzjec61e1pFs9SIusmJ1l7fTlfradZCaEOcqiY4OoXg/YRscjoYtgo6437zS865NWI/X7ht
 jGOGp+Z80MO/+dbrQTTzf6W1Jc5uhl+7VA35elkk2ZPsfkRvU7zl2nb+9P/M8hChZGXXZsgJpP9
 U+TgH+d0lrp94gtY1fJr8CvVDmrquAN7O3ujjIuf1xCMZLTTLUKED7KHIKu1eHIkrq7mEoTM00c
 2UWh0HDxxnwQe7frYpAVPabPgRFfIieS3Gdb0iOoLpQXOkwP+GMDgCBZWw7iQ3uGmLf8FE3ZbQD
 EAtuFud9r8Ie7duJJ2Hv9qLIr6u3OibhjTIqpvq/jkVcAFFf/14z4rrHLX+hZ9AAezRJPeOr6g6
 hAaofRuIl+ni/N/AeKunsiirgTSUjMAcaSIDOouNI9BrkJlHqBkcZjVYHxph4HfB3cnt5itg08/
 qaxuTjBMa+nqrL91pgDaYM2euHzcBgj4OLd3kg41velNIsDytyOoTTUH8w3Y8ZStz/Ta9fUsKh/
 L468eWdYpRWO3FghCEPjWk2k7ZCkIfQWknWkz76cj2OlHh5CV50aA8Upxgzd1LommICJy6Lfl8v
 atrJV0BbdbLg==
X-Received: by 2002:a05:6000:290c:b0:4dc:c684:7e4c with SMTP id
 ffacd0b85a97d-4e4e81936femr11592707f8f.45.1797264243311; 
 Mon, 14 Dec 2026 08:04:03 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:03 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:32 +0100
Subject: [PATCH v2 2/7] doc: build: install test/py requirements to build
 the documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-2-6c7ed0f476f6@baylibre.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
In-Reply-To: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The documentation pulls in the pytest test modules through autodoc,
which fails to import them when pytest is not installed:

  WARNING: autodoc: failed to import module 'test_9p'; the following
  exception was raised:
  No module named 'pytest' [autodoc.import_object]

As warnings are treated as errors, the build fails. The documentation
is still generated, but the develop/pytest/test_* pages are incomplete.

CI and Read the Docs already install test/py/requirements.txt alongside
doc/sphinx/requirements.txt, so do the same in the instructions.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index 65f767440bd..afc6bf830cc 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -5,8 +5,9 @@ Building documentation
 
 The U-Boot documentation is based on the Sphinx documentation generator.
 
-In addition to the Python packages listed in ``doc/sphinx/requirements.txt``,
-the following dependencies are needed to build the documentation:
+In addition to the Python packages listed in ``doc/sphinx/requirements.txt``
+and ``test/py/requirements.txt`` (needed by autodoc to import the pytest
+modules), the following dependencies are needed to build the documentation:
 
 * fontconfig
 
@@ -32,7 +33,8 @@ The *htmldocs* target is used to build the HTML documentation. It uses the
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make htmldocs
     # Deactivate the Python environment
@@ -55,7 +57,8 @@ The *infodocs* target builds both a texinfo and an info file:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make infodocs
     # Deactivate the Python environment
@@ -78,7 +81,8 @@ We can use texi2pdf instead:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make texinfodocs
     # Deactivate the Python environment
@@ -98,7 +102,8 @@ To build only the texinfo documentation the *texinfodocs* target is used:
     # Activate the Python environment
     . myenv/bin/activate
     # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt
+    python3 -m pip install -r doc/sphinx/requirements.txt \
+        -r test/py/requirements.txt
     # Build the documentation
     make texinfodocs
     # Deactivate the Python environment

-- 
2.56.1

