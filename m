Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AEC5606A32D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=nTLkd8Fz;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=B7jzoFcj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1BB1E60B0B;
	Tue,  8 Dec 2026 15:53:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XY5VBxgPX9NT; Tue,  8 Dec 2026 15:53:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 363BF60B01
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745229;
	b=Au40t9FFeiHM+0Bba2voSrwXUroVmFnfBtlz+RXJ8f22p5j/mhivz7qm8aIfN+FnPODO
	 dOhPOU1CWz+uCDpzmUuKdikXUxJgqkBodIRvo9i2Sg0vloX3ZfKsPEDC/YkjAGW+MkR0V
	 4YJ+Rb0lpVHkNcSfek5mPtgvVODm24snLQUbO2X+JriNYZsb9egA3Z7KW/P5/5wB1RrUu
	 f9A/aWvKF7R/OAxAKbugzrpwmeRFE/4a+WTAFmYGZuF0KXmm+qRSfhA+33h/QcAdRHAcO
	 twJZWbox+RENKzxIafpQwY/75mf0Vn/xkqEy9aya9pVn+5ePYVCAzIQEIeZZiR2znZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745229;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bV6LxU/em80ZcYohUryB3GOoRrbfyUYoHCvYlDKaZAg=;
	b=Ayh9qE2SU1+fIpG8fC0ZG4+YAVPw1EzrBSvUtDZ3fpE6JbRDr+MG22G1CSPEOi5KMNwS
	 gilkBs6VMF2/yQC3ik5bdVSvWYz6pMaajP1Xr9UaoQB7B+o+8eORocjCU4KN1WFmEY4Dg
	 Z7TBSnpfLLYpAFPHYazeopru3lKs4KFcmieGwqdXvpD1yOijG6W+iUs4UGO8j6a8htFwg
	 LGXfOqSGVAHHN1Xz2esQUbVYeRA7j83lyso3A2MVZfgXCrQfBFSgjOAlref1d1lhPUp8t
	 xfpZEDYptgp4/ptIsRZpO8yZGxCUKtMcspjHZqtSKRjWwwsVE51hNsYgxqy5IULyHsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=B7jzoFcj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745229;
	bh=bV6LxU/em80ZcYohUryB3GOoRrbfyUYoHCvYlDKaZAg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=nTLkd8Fz7QaWMkYsGH9mIt5n6850VrY/uDtLjfWZ09g5IDh4bQ8WwkZwm7gFF0/WV
	 AHhOLXHaukM2MTWLk/M7YrEnSEC4TuLL0BIEY+XrJ4qNJEfkxmP0Xk3bx3xowrGQom
	 y45ToeTCF6v/I4H054XuJPuO39+v3gupTcnCGSE9sC25z9Ue5jDhaEARuT8oXAphWG
	 VWNohcH3dDqB2cuIQ7S+MZ/e2VQ9tG7Uqi0TgQRI2NlOnAGIWT3Hj0Cd0r99K/C8El
	 SMjZVpewKs1dQ3wh+qSBFi93EYEN7BqYs7pCdzrjASiUw/gIWuUcikFn1+lezzS9i6
	 htGFHIFJ7Q0oA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 363BF60B01;
	Tue,  8 Dec 2026 15:53:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8DBB11C6
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6BFFF60A9A
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LmuogArGqOD8 for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF39C606F1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=B7jzoFcj
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CF39C606F1
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso42391755e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745212; x=1797350012;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bV6LxU/em80ZcYohUryB3GOoRrbfyUYoHCvYlDKaZAg=;
 b=B7jzoFcjiISpkmdbbuYPkwviDOWXdkVTzDSDtXMKjvwcPWvLBM2l79XX5xHYmyPrjJ
 L0IRSzeoWYn1als40ebZYX2PzjDckfrxsj7GNn3I8qdVztB18m1GDPRgHYsNzqz5PeQE
 UUxwrF2UfInPqWNZbe4c5jBKevH1ESxp0EDfKZcy7n/90Nr6V5Brwz7yxCz3EfXGlqNW
 7/rQurzO60xb9htzhy+a3Kq+T0VRI13ldWkSMYziPnfIMYgp8EV+hnNs38fyL8sNx/i+
 G99dd17sHvTcWrtdTkQyLPCJKyMzhJbcbxPKfnAICSfP0wgWV8sWHoNuiK5vxj7hFEK/
 iWWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745212; x=1797350012;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bV6LxU/em80ZcYohUryB3GOoRrbfyUYoHCvYlDKaZAg=;
 b=Np9+fk25JV/CTeGAczJ0UyXDEiblkEr/vKs00dR3Fp+oavbXagWcfxQtXp0J/ChkH1
 e2H09CyxfkfEuGtvGLmwDY+vYQrojUoSqnq7G8lTZWABmXo4kGIfWo2PlUcwfmjy10HO
 7Zl122qvjE+95qzwfrXGk5lq7l5xQYg5mBsVaommhq5paj8EU45Rmt73jMDyf9cDXISJ
 w75zqg+XnZvSN3S6ODan1eoR24Q41DTSSmsO3l1nSMJ56zAvEYGCwfHSwtaZmS60k26s
 5tgOihW9BC172MJt3TqOvHY3WvJneI3fMZc+HZa5NHRuecWERHtXdvC73KNak47P3F2t
 IJvA==
X-Gm-Message-State: APuU4Z/XLUxyp/39gTw5EUgYDwP2xbczUnEERnbI8sceV/+AkSYEIoUP
 zzc0K1Cio/kuQOuuR0ae4Y80lnH+B4crOb1G/y9V1G1m7hDthNkKgdcp3HDua0fzNWRm9t+HvnB
 LLE6PIfU=
X-Gm-Gg: AZFdTZfXEKsE6LnLAkjMJjGtHSaCMQb2Bhe3G7Ru9i8bz28hSp0Pn+/FsK6cYnDydGP
 MFqvaMxXe4Z+cih1Zd6y5uQODW8lXn/59GONg2uF4HrXRhDdmsjcL0bCWaZJ8cKWtd9Fsb1VA9p
 nVxoHgwP9WgkBrFG69r1GT8PuaevZOr6yXwXdhsMMS/XUg9IOWdTcq+7v6qzfm7g7Rf+ye7LCfK
 DRa89JkRKyoFw+CzRK2A/2+mHkuHfW8HswzAUaUgwy+Rdy7ilzT6iKiASQDWps1cAWl9EK6SZA0
 EBhfyBTwX8lvFcvmzhDZXH9NCKMmErJ0k3c4Wa9nZhxp2bP+doZuq/7Arf7tQJCtwBBnNVQTlSX
 QPoFmLZmKFQtfrq/6Gpk2G3th/HCVJFCGFQz4ejKXXG7BNxkJkinBlSj4bP+cLLed5GSUikoY+3
 4dwusWJ5DViEvcJXDtV3lIEURmotj2yFM6PY/3Uu66496pQtR2R+hbmPdMjnjo/JoKfgWvR3qz0
 vBrx20V8Fzm23DXRgJoN1h3B2qJBB6IC0EzFrv77Qzq8y7NaBg5j6TMgi3YN3dlZBmTbAf5XU18
 kYSi/5GN+bGEBHMg7hnU/Lhrb9NdO+cV5RRKdfGf/zvpLd8/TTVaw/fkqJS5zsZxb04hhKNjq0j
 ZPjKJvFY0dp9/xZl7ITsYGp/e44iI1dUDaPRcUDd7NSMwOer3Mv5CwJx2V00hmnOSeP6GGztwa3
 LTLqy1GQlpSw==
X-Received: by 2002:a05:600c:4714:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bbeb850fa7mr290220705e9.6.1796745212560; 
 Tue, 08 Dec 2026 07:53:32 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:32 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:54:00 +0100
Subject: [PATCH 6/7] doc: build: use pdfdocs to build the PDF documentation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-6-4e3a406b9748@baylibre.com>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pdfdocs no longer fails with 'LaTeX Error: Too deeply nested', so
document it instead of the texi2pdf workaround, and list its
dependencies.

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/build/documentation.rst | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/doc/build/documentation.rst b/doc/build/documentation.rst
index 04c1685e199..6a969132591 100644
--- a/doc/build/documentation.rst
+++ b/doc/build/documentation.rst
@@ -71,10 +71,12 @@ The *infodocs* target builds both a texinfo and an info file:
 PDF documentation
 -----------------
 
-The *pdfdocs* target is meant to be used to build PDF documenation.
-As v2023.01 it fails with 'LaTeX Error: Too deeply nested'.
+The *pdfdocs* target builds the PDF documentation with XeLaTeX. In addition
+to the dependencies above, it needs:
 
-We can use texi2pdf instead:
+* XeLaTeX and the LaTeX packages used by Sphinx
+
+* the DejaVu fonts
 
 .. code-block:: bash
 
@@ -86,11 +88,11 @@ We can use texi2pdf instead:
     python3 -m pip install -r doc/sphinx/requirements.txt \
         -r test/py/requirements.txt
     # Build the documentation
-    make texinfodocs
+    make pdfdocs
     # Deactivate the Python environment
     deactivate
-    # Convert to PDF
-    texi2pdf doc/output/texinfo/u-boot.texi
+
+The PDF files are in directory *doc/output/latex*.
 
 Texinfo documentation
 ---------------------

-- 
2.56.1

