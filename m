Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8380C606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 09:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sS7iRt/R;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Drc2X1bv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37E6060877;
	Wed,  9 Dec 2026 09:31:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuk9_iUFVKud; Wed,  9 Dec 2026 09:31:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D7F960879
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796808707;
	b=qE7XuCH/XvKycHIGdAbOl4p/2TSFrVC176d4P5k0L8KPZh82SmTtvHFrweEeKzixXsvf
	 j1prCyjT6IC/pZ2t/4z6n12kN3B4Pv9zsMuuqMUnE28g+B3/gXugR0M22sa3d5KIjcTnC
	 ra5R9Rd1OCc/eEvbsJKNphXr9x79dlA6Qy/OgUXOK4UuRHIrIc817vD34CKQYLHoi/Q7E
	 4waijbypWmi+KSls0U5u9A7s7pdpw3epODLCg4FtLt+DiRjvGjKnpleEtbsv2TMC9jMmL
	 W2k4Q0xGNWDqjvOJgA4uRZBIGGH9Tx2V0u9Oj92vpk+HVGBe/pPyIsv2gGU/CPZbbYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796808707;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ykdq9GqaOGy4jEpr6OTS8F4qVOCD17eQA2Vy8xRr9T4=;
	b=syxT7UBG1ppI36MVGbQiBXqpwqE/Z6vOFtO00XzRknAhvDD9Km7pNysjRmK9uOX8tWTh
	 EdyTVq9fgFUJ/ndZ/h2sRtJlh+pIV+S2Ecwjy5DGAChKMcGYNk79A75nLXZYXPXgkNHgP
	 izH+JoqvDL/BciNdic8dyOyGCzUj9AQwe1eQpHCbr+QXjoDO7TauAjk6v6yyYNI/WkmYR
	 wYOP18d1GIbmM4+AP061GP/mYC3o+9wjDVSNzHLBlnWVtOc0CeFbSKGlIjNxK1cgZ7K8g
	 MZGo8Ug/HQvi6dhEbw8iaw9k+lCH286wSEYBPabHmrjaBM1V5enfkCwTYfDp4yfKs7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796808707;
	bh=ykdq9GqaOGy4jEpr6OTS8F4qVOCD17eQA2Vy8xRr9T4=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sS7iRt/R3OiNTkWxRFiXsL1XtrFc2ITVPx+Aba4w5CX/fUDhAmzeTULlHY5f6cN4e
	 3hQM/l2dLdwv2/4B8rEkhwtKXCl9Wq/lr31JQI22dCrhYTjST3t3htFWKvtG+yJ8AF
	 qV0xFC1v9QXqIXXVRnAp/rwHnA9JgSoWGdMu2vcxBHUI/1oYJjLm/9meG4xWbvVSiA
	 kjXZ1Qv56s4O5lacfSOFyBK4CKHtzTtbg4Iz/5bMgsZMunJbASAooVmduIZYz05kix
	 oXs61N8w912DNTTq4uhxRJadVr0T13R+HlxVG0ij+65aUv4ns2aFc4EbuxQVe6iyWy
	 0x5/zI48g4Ysw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4D7F960879;
	Wed,  9 Dec 2026 09:31:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 58FB21C6
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:31:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4A3A680E14
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:31:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FzSPbD8L4Rvm for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 09:31:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1EAC080CDE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Drc2X1bv
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1EAC080CDE
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 09:31:44 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-491846221ffso695912f8f.3
 for <u-boot@lists.u-boot-project.org>; Wed, 09 Dec 2026 01:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796808703; x=1797413503;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=ykdq9GqaOGy4jEpr6OTS8F4qVOCD17eQA2Vy8xRr9T4=;
 b=Drc2X1bvWXvj3opcLRwAtSJw4/bn7G4VKARya/ml8M+XmdbeEVMYfZVdaMRRTo7QP7
 KxvblF9vqx0QJNt5VQdLy9tmK0q9xyJOsx62qeRmhyvvTJaJjkDDbdJBRSchLXWm+lc9
 TUKrzGABWXJ8U8nHCjWpdX5a5Pkns5ZDUwPdipYq6gKKyozmf9qolHZiyTplxCqmeSXd
 wWjc+3mrJLkhM4fz20/hWZS5uCb8SZqP1kqlp3pts5ycQ6GEifenquuhGFckowZWha6F
 USF5Kn+GqGbuCGT6Sw0kN6P2J5L7XI/KJB5En3XBzqSsjwQ01wkzmbaSewgtjnRaCqXi
 ZIXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808703; x=1797413503;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=ykdq9GqaOGy4jEpr6OTS8F4qVOCD17eQA2Vy8xRr9T4=;
 b=ZVQapooBG9hrVTulUkJFYwUJZnDXZpJcr91T/HlXVTs5FOL5hGElsedVO/ZsD0Z8bS
 nu87TNUzyIVqVBHDW8MlAJnVy2ZmCEScTqnQz+0cNRMi2ahKGNgsaPbZxiF2e3tDXTvx
 rC0a32FaHKG5ZS+qt8mxxtagzxaYQozQKDosNDzLbtwX54QDw7dUp+VokXpxhbctSlkm
 E+tcH7aloj91Gvl1L9R/tVKHOrVcLs2JElpxk0DipejD7bySbwYJdfEUmN6lXPSeutbF
 jqJBfO1YzYlUQxYpcc0Lqtn8tzwNXwuj/AXP1+RSIUtaCIidzLoZ9OwNaCpobFZtLzXo
 qTMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpPlpBjK+umc28gTBMqXcAkerYLzpuFOG9fke9nkVXJ3IQSrXSVsXYJagP6qrO2Nww4x/i1pI=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uF3fBUL/Xc3XKMTF7MtcLKPImtBjxiTqd/fpTn7PjqaC/l46dT1
 q7P7gtgJe6lHCj5Lm704CaN98TIDNWCyIaRIq4fEtgrhuK1lqwwlh5hmdQzmB4GIzuY=
X-Gm-Gg: AZFdTZeQOHgRy6RFIU9cRwhMlXKPL2a8xCrlIudiYHhNSX24FR7fhJA3tU0SEmJxoQ+
 67wgbcv+JsZWfnv02Lys2ybynEjeD3VQdOoDZdYiCNuEpwv7MGcx3MC3A1rMoCYJJRg+kaIi5zk
 sfkY6nXBqMYYdNuT0iNdLF369YJYVlEjfaorUD0FhCT1UVUfWIachA3uXn011oeldOpyCZyYUaG
 BLLDCEeXG5yowY2i5ctomYlqQ7k5a26sYUd3vvsAkGhrT03hs02/LQvE65OTFISqPoNPkFN6OeP
 b0u51NUkco+D6KykzFxYBVh8jo7cfkU/5naBMjFpcxlOCRuXRJYT+2u+y93clqI3Ei7TP5ZNMW+
 T7UNfqaxhybxNC91+UOA0NuxOMee2FouW+1zNZeZQ+LXTo7TtqElGxc1S91/917S6WdGcsFelRD
 KV9p+w9tjfqoa8fZya7f+eSvtcz7ybb7DopqOxxo02lTLQN8WMcAE2mrh8xWlyOGkIlYJ5kNuEI
 yAF9Z1z4q9D2QMS31KwEA9TcdJwDsREm/sAKHHNs0NqRuGi9sRclOQ3ziXxGQZGSNCSXQZMBwVZ
 5l9BP7AsQdf5Jp6zbg+VOBLxfM3kMXNWkUCFiyXwDZJTTa9vBV6xxlTVvPN5kTrA4hKyoHPOQ4K
 zeRmbaocae2GeCEr9Dsh49JoXkGrzcTgcsgjHDZM/XF3ixS+6PCEbB378xclpaN/c8ei7L+L8uJ
 X5rkWBM9EHqizSXR+Cd4UXBD1ISWHH/20=
X-Received: by 2002:a05:6000:2b89:b0:492:9630:6a7f with SMTP id
 ffacd0b85a97d-4e04d71b770mr2281132f8f.55.1796808702715; 
 Wed, 09 Dec 2026 01:31:42 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-f269-609e-a542-3b36.rev.sfr.net.
 [2a02:8434:7c41:c701:f269:609e:a542:3b36])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671560sm5085035f8f.23.2026.12.09.01.31.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:31:42 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Wed, 09 Dec 2026 10:32:07 +0100
Subject: [PATCH v2] doc: spacemit: spacemit-pico-itx: use mainline opensbi
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-doc-k3-fix-opensbi-clone-branch-v2-1-ec0cb3b0c75a@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WOQQ6CMBBFr2K6dgwtIMaV9zAsOu0go9iSFomEc
 HcLxrXLl7z892cRKTBFcd7NItDIkb1LoPY7YVrtbgRsEwuVqaNUWQXWG3jk0PAbfE8uIoPpvCP
 AoJ1pQZeFrXTeSCoqkVb6QMndCtf6y/GFdzLDOrsaLcfBh2m7MMrV+9VOf2ujBAlY2ipTiBI1X
 lBPHWOgg/FPUS/L8gHK8DLq4wAAAA==
X-Change-ID: 20261207-doc-k3-fix-opensbi-clone-branch-a54d7a3f1e47
To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>, E Shattow <e@freeshell.de>, 
 Yixun Lan <dlan@kernel.org>, u-boot-spacemit@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Eric Chung <eric.chung@riscstar.com>, 
 Huan Zhou <pericycle.cc@gmail.com>, Tom Rini <trini@konsulko.com>, 
 Julien Stephan <jstephan@baylibre.com>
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently the documentation points to SpacemiT OpenSBI master branch fork,
which does not contain k3 patches, so following the doc does not build a
k3 enabled OpenSBI.

The K3 support was already merged into OpenSBI mainline [1], so use it
instead of SpamemiT's fork

Link: https://github.com/riscv-software-src/opensbi/commit/cca121056f0cc26aa8e9c30b3a277cc09f6ad3db [1]
Fixes: ee7bd2529853 ("doc: spacemit: k3: Add Pico-ITX board")
Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
Changes in v2:
- K3 support was added in mainline OpenSBI, so switch documentation to
  use it
- Link to v1: https://patch.msgid.link/20261208-doc-k3-fix-opensbi-clone-branch-v1-1-b5d702bb1bab@baylibre.com

To: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: E Shattow <e@freeshell.de>
To: Yixun Lan <dlan@kernel.org>
To: u-boot-spacemit@groups.io
To: u-boot@lists.u-boot-project.org
Cc: Eric Chung <eric.chung@riscstar.com>
Cc: Tom Rini <trini@konsulko.com>
Cc: Julien Stephan <jstephan@baylibre.com>
---
 doc/board/spacemit/spacemit-pico-itx.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/doc/board/spacemit/spacemit-pico-itx.rst b/doc/board/spacemit/spacemit-pico-itx.rst
index 18d11d6671b..a256a69b299 100644
--- a/doc/board/spacemit/spacemit-pico-itx.rst
+++ b/doc/board/spacemit/spacemit-pico-itx.rst
@@ -19,8 +19,7 @@ Tree blob. OpenSBI may be first built as below:
 
    .. code-block:: console
 
-      # Clone OpenSBI fork sources with K3 specific patches
-      git clone https://github.com/spacemit-com/opensbi-upstream opensbi
+      git clone https://github.com/riscv-software-src/opensbi.git
       cd opensbi
       make PLATFORM=generic
 

---
base-commit: e82ab63cb18f9abefde245ac9757e112749dcabf
change-id: 20261207-doc-k3-fix-opensbi-clone-branch-a54d7a3f1e47

Best regards,
--  
Julien Stephan <jstephan@baylibre.com>

