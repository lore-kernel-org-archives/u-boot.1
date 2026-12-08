Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2CB7606A33E
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 15:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Jm0ItoXv;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=L2fDcbYg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A59DA60ADD;
	Tue,  8 Dec 2026 15:53:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EBso1Ehyd9Xd; Tue,  8 Dec 2026 15:53:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9706A60ADE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796745224;
	b=BEhkywgvhjQjUZzZkahVdCLc9hFp9vjbW/JpVgMguUuYf317sBqqsTNwfxKir3pWEbsz
	 T1xyZvGba3R28jYwwnttbQqBtxKd587xJovGitlcyIBdEqQM1tmIEr9V1hTQy8GrLTfXg
	 6B0iYP8kLvHE82x/Jy08YAC01waJQyjd5asUWxGM02Pp9KnydlM/0sGstUqrIxY8dAkTs
	 2pswBCs+CGxINZaM2DlIqTVU8LYcfJWmEZy/ccl1Fpq5COdA3S/aE6BpWCIwExA/Zdx/9
	 yTvq9IF1Nfg8kpyCYeuvWJWbKFCmg0ETLhOQc0N4g14RQTdvFz5n1Hqm7G02w18jaNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796745224;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
	b=nWLqgMswUvBxyQgpj4Fb0HSZOn1iiopkbXyo6uTrxal0wCxHkLNKYqbzEwBaU8tscQSU
	 wZj2WbNm1M0o5YL9IzNn/lbkXGv19oxt5kfW9+iqyV3OI0P6W2y6KYv5MHhzsL5k6Q/iQ
	 mK9N1YmBUB2p34R7nGY95J/Qgq6SvYge3fvMxFDjn5C412P6rtOqQsu53ljWuiUEcWts3
	 ffNNe37u39I0Z0kjjQOwtvyth0FwaMgdJDk7a8eVrt3/HzmjVl8DCTzFee4/82rpBX7xP
	 iU8IVbQHAW3cJm5+L9KWtDZ2GZL+36waLvD683hb43jKIeHBP8sGS4DLEC6LVGT+t5w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796745224;
	bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jm0ItoXvT9ouQKvSojotqBLN5LZUHG7Cd24MLx8PkdHoO0is/IrG37oTwpKN09Kuy
	 knyvEemAb71y34VDAXlX5gha2+Qoh/XAFaZgO9+YodRsNae/dOez4ms39lAMezFhTU
	 tI+GB/0AwW06zzVzATdAGEtGxMBYrIng2yW8z2GKKCOfDKWT8p3npc0klVLvzAO6vI
	 G/tAnvQOjbae0ad7tvRoTeuvlgUaMrXYMkf7O8bTgjQLHKMyABgYLvqBhWMoO5XoNT
	 rrtyEGGiavL9N/qVS+W2HZSvz0lEO5yTpVzX6v3+T0smWTYa3f7pE+nEFNBWEukzoE
	 ztSmzcst/0fNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9706A60ADE;
	Tue,  8 Dec 2026 15:53:43 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E27FB25C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C910140676
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bhlxgrR66OQF for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 15:53:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F21E7405C2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=L2fDcbYg
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F21E7405C2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 15:53:33 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso42391575e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 07:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796745212; x=1797350012;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
 b=L2fDcbYgC6Hnfk5AGdIt/hJkOFVqiHhcYUn7hm9PTXkU69Z25ptCgmUrMTYWFqraGa
 a5JbxcVgxHQpHcPziXtIsW58pYY6DRlB9mfBhjdnAPtr0irX9ESKOIKreHM1Sis6b/DI
 oBcPtYyZTBN1YJD3t/aBgqj2l+KBJqPuATM4fz52M/ECkPUWnf06FwTds2Ce6ooORGfW
 muD1F09DpYat0TzZODgjWYJKD4aLXpTN5EeIN+RA5taJTMktoFkeT/P9TyfnIRHplwgU
 FD6sA3yGup1Rs4JWC0ZUyV5X7CD9QJxrbAvnYJaHctfxN2tywvW24aJ56vX6MLc7G7aa
 7zMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796745212; x=1797350012;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TdsukrF8jlnR9JI4TJ5+xy6iOo0q6urrOASVQ38M6yI=;
 b=yP1ylMPUW6Rm7fxswzOGtyMnGq/OmweH4L7K5aNADYfd5sTEI1y8RiEnvUndPiytC9
 1HhDMuxl5oIHJRklQf+/XoUqTEOEx9Vk49QV3ZaqNYBUSdOBxpCvaXvgq8TB4r1mkVno
 5FQYktFF+GirE2jZDmEgyWZoAEE/uq0bGwz4JKXdUapGoMUe8lDFPIwopIZVC+kUxvFz
 iJMoyOzZaGpF5wADPLA11BoEIuJhOzmeJw9CHt33oe9pFOEvwaCYTinGPDdJWHBo5ijF
 MnRecQqMVlT9qMx2NszkhbIl0rnzv2kcAXV9EdnUBsNgWqXpzkjDWSjMkeY3iJcY+SGi
 vTng==
X-Gm-Message-State: APuU4Z9jIBi9EWb8OIcu3SLmEO7TGZE/ajDjp71QAFWKG1frpy0DyFYw
 0D3hIL/NRc6Tf2mZVcO7jvBhdTCnUNDgFEdmOpOpnme4n0DKsFDMDYdbNAWV9dYtQwsgDURQ9vF
 uFsSCTgI=
X-Gm-Gg: AZFdTZcJGn2fIcV5GI1hUDdJwsGJtJ3Lj9PSTCxKwO+e9esr4y+9x0HuNzY/TOcEDP0
 QSFB/M9QYHXt2KmtGxLEjaRNmYq58goZfI/lgntkfb6n74LYeYAVPM+AG58IIl7KuJf3hZLDJQv
 zlkkaWXIW7+iExIPR17e3PlZQrQI4w/q9y8vJlHpNw4ehfggT+rbaD3xIlhUzHxbadCKVXjG8Al
 EasJtudGHXZ4yQMwO05l5hsXCb/t18MEClHAPDDFzzKgDQP5gxYMrGpKJZiGEJE/tW9yeCjsXKv
 TKyPtpBx0gWu+Wu5V3foh5cJ2ZHCu8qzYBVbyOatD53R7TVVx0Kk6SF5280erW5EKDXqXEOItbu
 XnUuo9Q04SclgKI+wvlgmjiPaSPVZmqe0if+CSRW0Y1gqJIeKo1//V7G0Kpmp/o6f1eueSPxlKF
 pkXepI68sX/aP4QBe73jbOlHDatvvDPtDOvKbl4oEVn/5g/DOwwb2zgyrkBV2yUz068senbJial
 1vKZMRnRDgVEotpapo2CpRxk4YFqYbCYDlA8xhMwY1AHb+N6OwFsiIkZYelHyINPqAlQNj1WQ7c
 YMg4WzU1qM1JQNcWccv4tLVIB3SbsUVjy8E+3zd+/ln4J8qPtNF9sHb5GjeYxwCR18xKkzaKfDX
 u8Xm3emjQi5Ufm6/WvmMLOLlNKSw1AFdeRlmMKemf6XJYz07JxcqoHjTcFe7G7g5xfIcOheR7Q6
 rGsCymjRMcFw==
X-Received: by 2002:a05:600c:4743:b0:4bb:5f95:c014 with SMTP id
 5b1f17b1804b1-4bbeb8ac513mr267991915e9.19.1796745211581; 
 Tue, 08 Dec 2026 07:53:31 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm107107255e9.4.2026.12.08.07.53.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 07:53:31 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Tue, 08 Dec 2026 16:53:58 +0100
Subject: [PATCH 4/7] doc: pdfdocs: adjust \headheight for fancyhdr
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-fix-doc-building-v1-4-4e3a406b9748@baylibre.com>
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

Since fancyhdr v4.0, pdfdocs prints the following warning on every
page:

  Package fancyhdr Warning: \headheight is too small (12.0pt):
  (fancyhdr)                Make it at least 13.59999pt, for example:
  (fancyhdr)                \setlength{\headheight}{13.59999pt}.
  (fancyhdr)                You might also make \topmargin smaller:
  (fancyhdr)                \addtolength{\topmargin}{-1.59999pt}.

Silence it by adjusting \headheight and \topmargin in the preamble.

Based on Linux commit aa872e0647dc ("docs: pdfdocs: Adjust \headheight
for fancyhdr").

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 doc/conf.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/conf.py b/doc/conf.py
index c634e83b815..c2f8140d722 100644
--- a/doc/conf.py
+++ b/doc/conf.py
@@ -382,6 +382,9 @@ latex_elements = {
         \\setsansfont{DejaVu Sans}
         \\setromanfont{DejaVu Serif}
         \\setmonofont{DejaVu Sans Mono}
+        % Adjust \\headheight for fancyhdr
+        \\addtolength{\\headheight}{1.6pt}
+        \\addtolength{\\topmargin}{-1.6pt}
      ''',
 }
 

-- 
2.56.1

