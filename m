Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC880606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zUHX+Kib;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ons9+ETc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADFAC81F3E;
	Thu, 10 Dec 2026 13:40:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EfHJf2DwqEFX; Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9C18D81F18
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796910032;
	b=UbTv/my322joKS4uk8z1OSd2d+1XtNJBzIPoWaxgXe2/w4FmiqCfBTj+kc5knKeietgh
	 JDzxLHzshMEY0TU6wMv/lSlC2TsyXNPLn7zdN/EdgbzWc9Psc6YhJUYy49p6Mkhl+0BY/
	 uV5WFDLR/aK/xcPZ8tiAu21/UYy+UGgUyjaOx034ZbqMRNjceRLpYmY6M8LBIW0Fnlbof
	 5lrS6Yyg6sGf2n0wb0LBiyfwPdLBGPB0et9cTLXGcOD3pZzdBjK71cYXHmJqXbN6BXOdJ
	 PtvUr5qKscL0t0ReK4BfWG4joWHTf1IgZb94XCDFtYhhgjDHRaiqyogvNhNGCXctMaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796910032;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=F5fg0bSMgdpqU3dp9mlJDMZYIyub0nBNnYORg/K+pA4=;
	b=QSc49R6MMQ3tWGfe3XmyOg78ZWY70BDcI1WjHhSwec4CQ9p6hb8N8w66M1+UZysUoyBA
	 xnAewrgEboIr1ONCOvC5pMzut3ayoF064DDES6VD+SRgbqGFkZjQn1C8wUBya2NotVOmn
	 ovcez/3e6Ffd9Otm5XPHtKWwPfW4mIgKEn94i4kLNdsZ8BU13m7dOtD3i5VWy8/7j7S48
	 XzWC5FfJIlTqeKrl5ak8vpZERB2D+h69PX+aq7SWAZtXid3NMHc7lxH+XpAwuUKGWnESW
	 dOaR1ZUhLBEnPLfF6B5XRlHLOHEN47Y7Klu/DV052P8Ke60LgalJfoFHuAVrgUd0JwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ons9+ETc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796910032;
	bh=F5fg0bSMgdpqU3dp9mlJDMZYIyub0nBNnYORg/K+pA4=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zUHX+Kib2457KPdbwLMHTsQajns/QUmKNLHVCoRsBYTmtWISxNuON4O415o7K/z5l
	 ejdQzkpnDOzGqZLr1C64nVyxxgKHoyjA99ACnKKdIjXr4yoySDm6eIJnr3+RH5jpWy
	 zcITjsIjgSsVEJzfqy9OUcCHht4o2WVW6eS0JJgX+Q+78VWUI3VqdDcq3c98DYL/1p
	 xm2wcFV5jR4RmDlblF76JrKyEw7M/uZb6lHUylJqcdX5o7gnfPpa/d2uBv5uDILKvt
	 1LDJvyYn5kTf/BJRQAAfqBoA02KY/SqfjThXZ8ANkV9wE4T/ESezz02FDLzHqxvwxG
	 ZbYKItHP4SuHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C18D81F18;
	Thu, 10 Dec 2026 13:40:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C8666372
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9D9881F18
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nAiGpZas_pdn for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 13:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7BC1881F0B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=ons9+ETc
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7BC1881F0B
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 13:40:28 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so6452845e9.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 05:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796910027; x=1797514827;
 darn=lists.u-boot-project.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=F5fg0bSMgdpqU3dp9mlJDMZYIyub0nBNnYORg/K+pA4=;
 b=ons9+ETcmhZUoM95v0Rbg08+soETmgFlGkfkt890GR8dWD1vu1vnFHXJl06CQfc9dT
 YQ2Ty32KFE/j351OR1dw+U9Zpus782xZKOuwxO8T72oJ38BHWhKsW1bhwb5cKUN3GPt3
 m3NYEjKHLWWVZLM2nBxpG4naFp9S8ZJWCN9SgjaZWqniuWvJdXfviYQsqQLhRrsb7Vyc
 vVmpVxbFEQ4U1uDMYpjEnKFWZtV+W5wi1Kr98n2fQN4AYEkkXpYhU8eB4tddY/Gw7psz
 JXyqu+ABAQN3SZWdLPQpEu8wHGXd5xSeord8vmU696FhiM0oJnREif8rdyvhKQ8d4dM+
 TKLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796910027; x=1797514827;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F5fg0bSMgdpqU3dp9mlJDMZYIyub0nBNnYORg/K+pA4=;
 b=f+EAObFU+r3RAt+tVjp0vxHKcin1w+zFy4kaRx5/jvdPV85IkrerVuOpPNpJ73Rjs4
 XHFwUHCfEZCaoenxjvK7Ata/5p8pa66pAXJQQi7pi2uxf0vDKbLBxfFEmdMwf24XzhNL
 HT2PV/ScV1BfZKb0tnJYdAXRTgRKno4VMXg6OdXk15jA/uRDhkTB06ulFSNwdgfQ1avx
 Xgk02Ht/wgGIG4hL8SgJln16vIPKXjvRR9167WeutWCRHHXrcJkzbCucdBI05doQPBV2
 sOvgJIXcVAbmFhloqlCFR7wJ9hGd5iYbGAZD8fPGYMn9lzbPKZVYKXvc8phhB5LC4ET+
 BKew==
X-Gm-Message-State: APuU4Z/0CtnVgpVYnS15Epp0ZF988BRdvoTMyX60qGoUMPZep27v0fDL
 XFLKg6Kg4/8lC/HIGwDgkyP5G16kpNyRsZrVcHGrMBVg6jEFLr7LxWffzR1b23FhxDosh827q3P
 UnyRm
X-Gm-Gg: AZFdTZdyfiPplbgvC568tC2yxIOrYa2lDFnQQ0YSxXyi+oQztQU+P3X20p/htlf1E5+
 VF0lMh8dAcpmwpk535HjNGNxjOeX6nAlUleuZ1hL6J6mVRpGLWi2IwItUfsKm/jl2MfiETR70ds
 +49JB94fhlxOlJRlTB4snhWGGQ2Nad7PNRHF6E0uf6UKDNmCoWxMsb9+46Esqh1LjkewEdhXWY3
 1wNopZfHtYa7NpDCXAgGOVstrz2hI116rFzDOMRlsSZGu0cm9/v14aXYFQoORffILUH1JwbyEFQ
 P4nkr8c3kFY0TL10b1jAARFNSVdzSG3hpRgXNony+oHXNnUu+f7ilP1FYFMEGNQnejcwHCEg6wJ
 AJIaMUQaEpXvHAWV7pVhh8rn9Hu2kdiJK46V1McFR9GcfW2cYzapnJqrfhETphKj3kHCZJBeR7t
 ozyi/cBgmxUistzp62Yx5vjgNDFigNJJZF7MjzBzpUJ6Apyhu1xHN7VRxsImiX/JYTc72prq6Bk
 /PMhwQIjdWFVDinMyjjK0B/C3ryJGCIOXjDUfeGWWI8fqqq6MksEH+JjhbV/VjvaigrKJqCX0p5
 gWS6loabRlfiWAkLHRTPknnAsypKgKsEM3n/W2D+DS92uolvtWo=
X-Received: by 2002:a05:600d:105:b0:4a1:d291:d863 with SMTP id
 5b1f17b1804b1-4bc19d9c4f1mr38735965e9.4.1796910026536; 
 Thu, 10 Dec 2026 05:40:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029006aa2sm13409243f8f.37.2026.12.10.05.40.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:40:26 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/4] patman: remove the modules buildman still uses
Date: Thu, 10 Dec 2026 14:40:00 +0100
Message-Id: <20261210-remove-patman-v1-0-d1be3b14b16d@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALGrGmsC/yXMTQ5AMBBA4avIrDWhxN9VxGLUlJEoaUsk4u6K5
 bd47wJHlslBE11g6WDHqwlI4wjUhGYkwUMwyEQWqUxqYWlZDxIb+gWNKDUOCvOi11kFodksaT6
 /X9v9dns/k/LvBO77AbmE8qpxAAAA
X-Change-ID: 20261209-remove-patman-7fadca46bf38
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Michal Simek <michal.simek@amd.com>, 
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, 
 James Hilliard <james.hilliard1@gmail.com>, Moteen Shah <m-shah@ti.com>, 
 Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Johan Jonker <jbx6244@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Peter Robinson <pbrobinson@gmail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910025; l=2399;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=dHQxM4Z4EogKi5Qj36/K09esFaDXiFF29XMLVioHGoM=;
 b=WeKQ45TAOexKFXnTl9C0JjfM84Ou0TpUc09rjypDRu/poKU8gxXNx+SVggFPIyjnLvvn/4hrr
 hoFW7S2bjkBD6LQ6lovgI7SDljxYV2FUx8XUxlngVsEqET88Jhi7eWE
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

patman has been maintained outside the tree as 'patch-manager' since
v2026.07. What is left in tools/patman is a stub plus a frozen copy of
the commit-parsing modules, used only by buildman.

Patch 2 makes buildman read the commit list straight from git, patch 3
fixes stale references and patch 4 removes the modules.

I hesitated to remove tools/patman entirely. For now I kept the stub,
which only tells users to install patch-manager, as it has shipped in
just two releases (v2026.07 and v2026.10). Should it stay a while
longer, or would you prefer it removed in this series as well? I can
send a v2 doing that.

The patman references in doc/CONTRIBUTE.rst, sending_patches.rst and
.patman-defaults are kept: they are about the external tool, which
still works.

Tested: buildman -t passes at each patch and buildman -n -b lists the
same commits before and after. The other tool tests are unchanged.

---
Guillaume La Roque (4):
      buildman: drop unreachable code in determine_series()
      buildman: read the commit list without patman
      tools: update stale references to patman
      patman: remove the modules left for buildman

 doc/develop/python_cq.rst      |   1 -
 scripts/pylint.base            |  16 -
 scripts/style.py               |  12 +-
 tools/binman/binman.rst        |   8 +-
 tools/binman/fip_util.py       |   4 +-
 tools/binman/fip_util_test.py  |   4 +-
 tools/binman/main.py           |   7 +-
 tools/buildman/control.py      | 123 +++---
 tools/buildman/func_test.py    | 129 +-----
 tools/buildman/main.py         |   4 +-
 tools/buildman/pyproject.toml  |   3 +-
 tools/buildman/test.py         | 108 ++++-
 tools/dtoc/main.py             |   4 +-
 tools/dtoc/test_fdt.py         |   4 +-
 tools/patman/__init__.py       |   5 -
 tools/patman/commit.py         | 114 -----
 tools/patman/get_maintainer.py |  64 ---
 tools/patman/patchstream.py    | 922 -----------------------------------------
 tools/patman/series.py         | 487 ----------------------
 tools/patman/settings.py       | 444 --------------------
 20 files changed, 200 insertions(+), 2263 deletions(-)
---
base-commit: d61c3cd83d7d2d9dc036f7a9554bfec8be62219a
base-tree: https://git.u-boot-project.org/u-boot/u-boot.git next
change-id: 20261209-remove-patman-7fadca46bf38

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>

