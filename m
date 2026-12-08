Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28EC606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JnJB1RGU;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CKcR/13e
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8193260B16;
	Tue,  8 Dec 2026 15:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HAzY38KXIpzE; Tue,  8 Dec 2026 15:53:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 62DD060AFC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745232;
	b=ZB1PO/xaPXgd43zruyVK4bFWfd2PeTBOG3lDkwSHoWFaCxKwS3vi0auK3GgFtGNrWP55
	 WzKi8eUFoE5TQO4Tajogyz5IDUtnRgkJMp3gZF1WXxGRqC9MAGLfPiaBPKBLsuLxFim0S
	 5nR8e8i3EYPuOTK3VAiPC/ZHbVDsu/sfRdMVgL98oGrQRlQiwR8sQXP8mKrNwZ87+jcqw
	 UAzUJn6xZusMh7RW9IYWrEOLHdh5NtoEK/tocV2Zxeb12Itn/hbrDmWM7yiyMYVRs9bzt
	 rGkQTDpN00ZXab++5N04LnqmkcegefurZyL56pADWXSIV9F9iX5k9Uc6gFJz59ZPsOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=gDaK69L+qu3QWCyRtrlCxl3VzXZ/Hn53J2C0qaYINF0=;
	b=X7p1vw/K7VsRhWwY10GqWdUlLroYNsAldKWP6eENTUF+yDdApQ8s7CwxejHk0UdqIc6c
	 4MCaXKq/2zteIzTqVV5+ewTS/8zqjpaXJ5VsB4L5r4TfKEqFV3NxSFiYfFXaXw7441W6u
	 hwtdQESMnzfIqC7dCf9uoX+zm6Vzs/Z3HkD/kETjkdhdyZvh63Wj1Mcq80M+7WfVDL17T
	 bAdV9tq190YR5Y9oL781iEqUu3jWaT+T0iRURKTY2XP0Wo906I6tbsJ5Kso4NggUDzvNd
	 8Cq0XXrXg/IqXhvYxrO2KG2HxarwuGb+Idd7w5CghRJsgYU0GmQrd3Dr08x+goE9CgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745232;
	bh=gDaK69L+qu3QWCyRtrlCxl3VzXZ/Hn53J2C0qaYINF0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JnJB1RGU1juyyMvG0xrYRFp2+IG9CuJXxvzlTbVAEatdnNsPbpAw69yHXujBT0U5t
	 vApzZ3dGC8BhO1PngzlU509eLUY6KB4EV/y/gzK4dRhVdKFn7y9Bf6/bv4SYYCLVPH
	 0PR5Cz5UehALL6QZ8IXgFy0z2qYI6dWjyN5nORmWQn8C4eQO0wuxzzinlkOeP1IYub
	 RIzNN4qC5WhcIxp6IEJWGfjIX6WWC6iUYHrvgBfkgm4wn6Qk8xwloDfDtzzirdZRNK
	 NbrWaBv0s+fKNQ8E17fwWlBnMZo+vseYh/Zm07fmfQ/rzDaU26MYxv4DpJ6N9ylBnZ
	 5rwI4rj6GsD9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62DD060AFC;
	Tue,  8 Dec 2026 15:53:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AA7D109A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8D508405C2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jsUIud0Pl-0v for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6CA6E405CF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CKcR/13e
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6CA6E405CF
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4a3517554f7so41208235e9.2
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745213; x=1797350013;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gDaK69L+qu3QWCyRtrlCxl3VzXZ/Hn53J2C0qaYINF0=;
 b=CKcR/13eVkPVyRTtq+HWPy9yqgiyrt4xHjtCP9Zue7ZWpR9l4dlChmKO9xwXDH0hns
 UmoXKhN+QfskR2LGJAzk3trIBAVdazKrkaat1nLmiYKDZyNt73VMuia7sqhmrGHeAXe5
 pU9nFFA8BN9BOn3SOjvCwv6jt3oZTGVH/GFPgYQkqcPgTmsdrUeVLpFMLxZY7v7ERgE2
 wQR0WMxtBiXLw6O/nMyBQ6VEXVUI7mY3oike7Xi/7QzOmdzALn+Lb5iqTw2qXgjidQma
 opMAjt27erh68Xga7i29VS31r94ESiSBKmoQeN3hb60m+3NqPLAzHeqGtbuoh0Jk8xz1
 CehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745213; x=1797350013;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gDaK69L+qu3QWCyRtrlCxl3VzXZ/Hn53J2C0qaYINF0=;
 b=wwBcDQOh9BagBpY3+5nlyn2V4QLtD6w7UAyrw83iU4LjIQfbGAn1v8ieH2cw2bzJMC
 ribqy4XzLZYmjQJViVsAtOD/LC7PaW1e+HStziBjpi70ycbNtAWJ8RGPHsMBDP6PuJrz
 p9bxflzk226t2OFY2xq8+6Z5mXhMsFEPSFTDL7FWeqRpjqTFi1zdz/mTF7t1CIpthG9/
 /eEwcrxg58N7lfNNPgrNmhH8Z1uPPDzOFwKZucAAdc+RUamgLwVY/3qgxuqQTi7wBvip
 MJvIc/m7RBt/A/22ghHJOPAt6wnFhjdL3+S0rIDfEpWmG8kelYHEvEZIoZpAmkpc9bvF
 /nNw==
X-Gm-Message-State: APuU4Z9eJfV/E9kWo7TAm54VMfZzTjG+xmZFj+DzkEkd5EdQ6952Xg9m
 vRadhD8pbXOiO+WWiLDsUr7lhFofzxYWWJiqjskxUZUrYR76F5At5juBaXlGlA7yO/PXRgIFqEi
 1jZcoUII=
X-Gm-Gg: AZFdTZckKRVHO07WEmZ8Bb23lL0qELU+xSEH7BvZVMPK3nSniuPOBk/vRbVrMt7q999
 nbv8/duagfYOJyUWZ8N9GrTXEo1U3ycigyISmoFTlTy13tVXsMX3QSVaiHD1QB48GC6Prkk3mf4
 TrAl/68lv6/aHz7fGt0BLsEIe4D1cx2eegrpQ/MS5fpPTJK+AT4t1z+Kxo4j02Bbz0hA22U69Zf
 LetlPj0FzaGBJQZaqkBf1WvoLBdhrTXBBTo6TlIDLoUwfXlmF7e0SlWvHdBFzg9HdllI9d2yotb
 ndYWHjw7fbBM2T66us8KHKSbcbynA+1wssHiFiSSJHGou2eivmaSBu3eHXpbxtVpi9t2FStXi87
 RB01RvSwvjrlGwjLv/agI7ka/cVRT/7HSEDa9Hg9CWAGaQal9v+HO9eR7Y07jWaU7FrKTNgbFIF
 PwOpLqKAIDQLoxLwgCwpVZWApDKU5MC9sKMf4sL+iCdC54LVXZUagtVRnKWEB9SnqMaJPMUGxsM
 wbl2EHafelalXbzDSLIB5YaTkdSRSPJ8J/PSSdfGsNg9YaEitLnfx0R9lbRxX9AO4zyLWFDOPf8
 Eh5ChV9PEUzHK4cs6oioqSccU7oB9x+0lDZBC9OlcuHvTXJGUKhTMuCg/COgFGMYljICYXxMGwS
 ZYjdjRJYPQ3mu/bXKtG2YV1zbfGZNYKz8fDPl8qczV1wNjzOHiXn7Dnmc6iI6hRhSsrxnA5oyk+
 1X0jqYxtadaA==
X-Received: by 2002:a05:600c:a106:b0:4a3:5a7b:6002 with SMTP id
 5b1f17b1804b1-4bbeb8cf96dmr222282545e9.28.1796745213114; 
 Tue, 08 Dec 2026 07:53:33 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:32 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:54:01 +0100
Subject: [PATCH 7/7] doc: build: factor out the Python environment setup
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-7-4e3a406b9748@baylibre.com>
References: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
In-Reply-To: <20261208-fix-doc-building-v1-0-4e3a406b9748@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
index 6a969132591..077fd317df0 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -22,11 +22,11 @@ modules), the following dependencies are needed to build the documentation:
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
 
@@ -37,10 +37,17 @@ The *htmldocs* target is used to build the HTML documentation. It uses the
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
 
@@ -54,17 +61,8 @@ The *infodocs* target builds both a texinfo and an info file:
 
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
 
@@ -80,17 +78,8 @@ to the dependencies above, it needs:
 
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
 
@@ -101,16 +90,16 @@ To build only the texinfo documentation the *texinfodocs* target is used:
 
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

