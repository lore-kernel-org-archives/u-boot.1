Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF74606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d2Qzr8vr;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=SQMKQOWr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1777380F3C;
	Mon, 14 Dec 2026 16:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4HEzcyamEXtK; Mon, 14 Dec 2026 16:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1EE6A80EFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264261;
	b=KN9D2XWbG850dg3QFIrfr2egySZdgn0kyQkTzLqWxgO0LIsod7Cd0on52hZ8c7jrXz9Y
	 xPOZCnoXBQMKUimZwcXVRaifZ4nGzz5WUpGS7GCKZFzWt7ey4Z9tT3WR52EsBOOkzYdtq
	 V+pP48fCwikJbgbyKbfoHoZn+0BdzPQxpTAdSOzmNgK3ghFRd8p13TwxeoJJ36xyu9Fug
	 pgXxgM/fTSBE6iuJ0FNfkIrj5Wdfux+BUII9Zp8h9Xt8G+G51N/Y5+LuTU2LQfcCBSpcN
	 jt8cNL474z2x7v+wNzhC3a1KT6t/WZPhTeWvwgiYA9wgI/CN/Vqz4aUadHHcmSmoOzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264261;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=l+tUHoWeVm5P3pVWpni+9GQIxaRqvpTyUN4qRUxc/50=;
	b=D7BtVhKUVI7YmgkXwzJD38cdVKttob8P+QawhPP4EU3zRE9CRl7YB+4im7Leq5DGdUD1
	 OLnhjjJoUHah8vNBq1ix+CHb/C2THC0aYg3XJmYqkn9jl9uzlrwHbky+IkM7M4x60xv0I
	 JfmQoIc6Jvtza1hHSyPGefuj4d92/FQ/wYxwzS/kaaTG1mIQaAhRQbimLTTWsEjw7v6YM
	 noMtcvJJQSM48yKG9s9FA9szSB0+XbdImofio4KETQu0AVsubQQerfPHImQOugnTXEgbV
	 +P0oud6c7FX1UjeamyKn7SebMhkKqyAsXJVPnzoR09b3iWIbA3iRdh0khk8B3xuD6kQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264261;
	bh=l+tUHoWeVm5P3pVWpni+9GQIxaRqvpTyUN4qRUxc/50=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d2Qzr8vrO3zjL9HHfPv5Ir3RMRCcx5Drrit5h1ZeI9JnpEoK0LuE0ifefAvSqgxHM
	 bp+3IsGduh/j8YVjUI/dgUc0m+f30TOYZdDuc+7kEoBIwKU4dCLNctOJl7+xRz8ZgC
	 143rfyxTbqGPIyTLdEeJX9B67bTP+ZwDOkEJuATVdhQKLstY6+D3QOxoLIhklxIyj/
	 wKh9ivhGAlcFYbSJqdRa4E9glm/tXmDRMM6VDu6vLwLOYCmf4KTe7kK20+kT01gxWa
	 NZobNHzfAT5dQEaUHyVZaRerqfc3slt2G2E4rI9egNq6qvQXltDEx5xKsoDvC5bL7a
	 kHRKNTKlzvpCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1EE6A80EFF;
	Mon, 14 Dec 2026 16:04:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 56C37111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3C0CC40118
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CLI08I9z5wtF for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0CC204008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=SQMKQOWr
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0CC204008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so1983075f8f.2
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264247; x=1797869047;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l+tUHoWeVm5P3pVWpni+9GQIxaRqvpTyUN4qRUxc/50=;
 b=SQMKQOWrX3MAfuqyxl3mXFFSBufVU9IKOXrS4iOForXlqBZ3Hmu4w/CNRC/ncGgJFa
 UpKP04S5IQRSndcmBxpBGYuBkmvw59aIr4pNs4ksxuDdehiwCUvpwNlHg38TQJtTw4rk
 uFvjjckIhTSQbUDP4nUKwMY2F3EtKX8f0eNOBlRZShlZV3IBGucSWjHDD5lgUJlG509h
 U8RV5Fu4xenSmSg3JD6rHJJ9T02em0fw7ppfva7C3LayXscFLaWKYKILqjGN2KFcTEZP
 F6gv3JztJV3eOCGiT1XKXkJteiQTmefKc9UJLELjIIjLTt/8xGxcHpZg/KCYLZ8G862P
 PwbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264247; x=1797869047;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l+tUHoWeVm5P3pVWpni+9GQIxaRqvpTyUN4qRUxc/50=;
 b=frjLyjpJJOQzRxfE5RXHLcNShFO7yKb5FHcCxAWBfisX9+GHoNXA3bl+XUXJA47EdQ
 aDjS5UzQ/b0WA36G+ihuaguvRIBWufyVougfKiHXJ9k04KfP3GQ02aSYSxquO6rd2tiU
 PTNCWPaILVyy7N6ViG1ourOrHlvkY6itEcKwk1vn/cXOt8/DDeXKoIxWS+YID+ehvH6x
 fpIAzigMX02ppUWA//faV23KxKSEcpBwFJ5wPrNEIlHLnyZJeH6dkMqjlVqcoAYYBrxB
 HZmINYr9xIlGxSLN1WjWTUhMUBCz4/ICSxOwctruHJRO70LBlXhGtDW/0mqBCESvKruQ
 J1yg==
X-Gm-Message-State: AB4q+uE7veVQZ0hh3vp3Jgdtx1gL5bdE7n98AY2GSBdpzl8hTT+CdOXB
 pifDzgEBsaI38U4cgV9o2a16jFKjz0ztCYeKHZuDU0nRq1+sVkevj1fmiSx9vFtRD94tJAm0LVT
 QVBMXPR4=
X-Gm-Gg: AZFdTZcOYv+DCKGHu2jfjTv9N0hcswOWyHkXiIcr4YRy6ND03oskTE+aeD74YgopD63
 m9aQFvsEx9Q+WfNa6vaP+zd+f3Hf+arjDHAIlpQv4a1v3OF9UNLSr3dTvjeiQfOBamguiPAo6gZ
 1qonFIOTmAbJ+TVvDGBP/llGEle9Zg0wZYiXfdtMedKDuvo3XhgFlTP/0xnxtZ2cH+iJtnkR7pF
 zYpKq6ZAU0oDqZN96AQ3+3NLIt1oq60VuIeMnMtJLgsMgj0jdfj9gZZwog1y14XQEW/DisoGupy
 hFuBqD/lLM9IdNHtUZzH+zUwM4ACnUGsqxxV966bvuRy/HL72AFhl9SB3PeksZmW3Sb9psbcYbY
 G6g451tRufZNLvk5LHqU6WYDu/QhMFh2vkdgarEKVMmyRDuy3ZuIItfvNfQSTUCocEugIeGMkYq
 fuKM8ZLgTF+jlVEjJajZAcmfUesYGJwLu77GpKuLTCcl9nskcnKWA4L+RA0w+5eVjrZPTzGlG21
 pFDr7oTSfQDyxgTc4dkr2xoZnafKMHZt474lZ4uvGrvaPN3SdXYBHPz8C0+7ARG5pSewP3+W56C
 muZXSGcc/RgHDfWbFBkoMeU06z2dvPAZN/D16dIDP42FBrAT6JS9iKA4tIAk27oX34+iI+J1h8v
 4aKDKw7gWdNZ7EgoXznc/ysSkFnC5dbaNvSVtt7LlJQ2Jdnp1uAtbI/aduGXcsnMZBr38K0EL86
 EmsBd4nmp5bHSdmq6yZVzh5htr0Ou2q1g=
X-Received: by 2002:a05:6000:40cf:b0:4cd:f74a:cc73 with SMTP id
 ffacd0b85a97d-4e558bd5184mr11948044f8f.45.1797264246799; 
 Mon, 14 Dec 2026 08:04:06 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:06 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:37 +0100
Subject: [PATCH v2 7/7] doc: build: factor out the Python environment setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-7-6c7ed0f476f6@baylibre.com>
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

Each documentation target repeats the same steps to create and activate
the Python environment, install the build requirements and deactivate
the environment.

Describe the setup once before the targets and the deactivation once
after them, and only keep the target specific commands in each section.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 53 ++++++++++++++++++---------------------------
 1 file changed, 21 insertions(+), 32 deletions(-)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index 2747138fe9f..495215399f1 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -23,11 +23,11 @@ modules), the following dependencies are needed to build the documentation:
 When submitting patches for documentation always build with KDOC_WERROR=1 to
 treat warnings as errors.
 
-HTML documentation
+Python environment
 ------------------
 
-The *htmldocs* target is used to build the HTML documentation. It uses the
-`Read the Docs Sphinx theme <https://sphinx-rtd-theme.readthedocs.io/en/stable/>`_.
+The documentation targets below must be run from a Python environment with
+the build requirements installed:
 
 .. code-block:: bash
 
@@ -38,10 +38,17 @@ The *htmldocs* target is used to build the HTML documentation. It uses the
     # Install build requirements
     python3 -m pip install -r doc/sphinx/requirements.txt \
         -r test/py/requirements.txt
+
+HTML documentation
+------------------
+
+The *htmldocs* target is used to build the HTML documentation. It uses the
+`Read the Docs Sphinx theme <https://sphinx-rtd-theme.readthedocs.io/en/stable/>`_.
+
+.. code-block:: bash
+
     # Build the documentation
     make htmldocs
-    # Deactivate the Python environment
-    deactivate
     # Display the documentation in a graphical web browser
     x-www-browser doc/output/index.html
 
@@ -55,17 +62,8 @@ The *infodocs* target builds both a texinfo and an info file:
 
 .. code-block:: bash
 
-    # Create Python environment 'myenv'
-    python3 -m venv myenv
-    # Activate the Python environment
-    . myenv/bin/activate
-    # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt \
-        -r test/py/requirements.txt
     # Build the documentation
     make infodocs
-    # Deactivate the Python environment
-    deactivate
     # Display the documentation
     info doc/output/texinfo/u-boot.info
 
@@ -81,17 +79,8 @@ to the dependencies above, it needs:
 
 .. code-block:: bash
 
-    # Create Python environment 'myenv'
-    python3 -m venv myenv
-    # Activate the Python environment
-    . myenv/bin/activate
-    # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt \
-        -r test/py/requirements.txt
     # Build the documentation
     make pdfdocs
-    # Deactivate the Python environment
-    deactivate
 
 The PDF files are in directory *doc/output/latex*.
 
@@ -102,16 +91,16 @@ To build only the texinfo documentation the *texinfodocs* target is used:
 
 .. code-block:: bash
 
-    # Create Python environment 'myenv'
-    python3 -m venv myenv
-    # Activate the Python environment
-    . myenv/bin/activate
-    # Install build requirements
-    python3 -m pip install -r doc/sphinx/requirements.txt \
-        -r test/py/requirements.txt
     # Build the documentation
     make texinfodocs
-    # Deactivate the Python environment
-    deactivate
 
 The output is in file *doc/output/texinfo/u-boot.texi*.
+
+Leaving the Python environment
+------------------------------
+
+Once done with building the documentation, deactivate the Python environment:
+
+.. code-block:: bash
+
+    deactivate

-- 
2.56.1

