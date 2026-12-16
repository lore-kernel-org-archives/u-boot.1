Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2994606A329
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 23:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wgj9ndVX;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=rQ98wN9i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8816560B4A;
	Wed, 16 Dec 2026 23:22:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJq3DbrBggjq; Wed, 16 Dec 2026 23:22:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CF7F860B5B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463355;
	b=fm5g8d/VgEpQdvfkeLjldhq+Lm/Et0v6+vSSm3YKos8XrvYDjKi5nuz1Cr5FacgH9sUb
	 +0zAn9GoOlnndgrRG5qeVLOQQXmWd0nBV4MPlzgDEF4PMUUBtXiuU/nWrGteK97IQK5p2
	 ZISFJiPut9fDeCXHiHqLxScSEoNeGcAwVhKaz0QyIhcEFuZb7r++RUMTqsCCTgOwhLAgT
	 RD8jeSS9XMwInJ07hCscV8EBXs2bz+LfN2NYcMSlcSUfV+zFAxLaSZ9b2GtIq4ro+/r4C
	 aXUsUjrbOYqQaXntBaFd+GUDqzRWbebE4OVXx+TG0Th7l4knXpgL+JkJV3zmx7DS/Zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=ipSsvH2jBFlu7vx8NJVbix4gEeV4gpdEp25ZtBi74lY=;
	b=V9IPVpL3GuVE9PwJ9ItvHvbxsfZKU6WipGc9AKdeAwbd6VHYJVcbEaK8k7igu78zHTXu
	 Vb1SLjZD6MNIci06IAL/Lhm+92RbyDIb3KKxKp4xZ2EtLaY+Z9AlfbEf4mZmUb/vq1PkS
	 QfYpfCtXSgbfhMMdLXFVIBw0UfzWuyag6C3cOIbjak8F0b3FTqbaLgv8fVaGnqdLWph8W
	 5XzqqMH3lIYaMw7dG96HqOq4LsiTme5x+yMQ9h7nNllcpU9MaIY7mVUNi1wRnAkmxkdqs
	 8XZUs6pw9xrRqJsRtsDM8ehwdLwJiEgnSdM8Kfl2Rc8ZnHPHGczjUaBjK2JGfPwsJ+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=rQ98wN9i;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797463354;
	bh=ipSsvH2jBFlu7vx8NJVbix4gEeV4gpdEp25ZtBi74lY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wgj9ndVX2CNlC145EH8gtos4xfk6IgHUwQW59VhhbxVXBz/G1fuVPV+vabj6EOu9v
	 Q8TDsVDOipsTpWY9G1evftVGH2TDkvGe1bG5Jd+/ZnQ94eoFmLTBba21ozZu/gN+3P
	 JSyxUO3kMMIllv/PdI576yg2mrjQ/wBVv8wXMGQw4sJVTs6mVxev4GM/0FP2BTFI6a
	 GibZkcEsujepLiSqV7qSsYVyUUzHiyt9qj5phx2QF9ozAaecHJMpyLR8H/2LUdDNa7
	 ENYbF51SRU3bkuxr27gdm+7NBFL8FuMgZ+/ULVq0UbihSDl9pf/QbXMXafoKjUomka
	 zHmV9i98bhgPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF7F860B5B;
	Wed, 16 Dec 2026 23:22:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5859A1836
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E83460B4A
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RTpAWwboeV8y for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:22:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8723F60B5D
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=rQ98wN9i
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8723F60B5D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:32 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71d96a19c28so94430eaf.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797463351; x=1798068151;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ipSsvH2jBFlu7vx8NJVbix4gEeV4gpdEp25ZtBi74lY=;
 b=rQ98wN9iRCp/rIu2oKD9As9In4QDtdN8ljFXLJLi7DpjTK6WMjAzYBJkGdzzfg8uW6
 rk0fH7+43q4/xANnBIganh9STcfykNK1QT6MrsHqKhSkQ9vhKvm/I6ESxNstAITxmCYV
 9f/nUQOknxqTP6IXCAH76yBQqhiZ/RvRhAmY4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463351; x=1798068151;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ipSsvH2jBFlu7vx8NJVbix4gEeV4gpdEp25ZtBi74lY=;
 b=hGXaa9F4sQfB4IFaAb8ozh6pOLgED+us+m+DSgh0kdVDP4WuEQHt7A7lTeNIauSdWP
 xcH5W5n1xTbMiohkxkNXcrBs6TibxeQiy8qtzNDPsWu6wlxuk9FWODjyXqevyD/46FZd
 8rL8KpQnX89wpeSI8Pr17DfGVteaqRbRKa/Z40AY/M6dJmPm5+CdZUIC4Uq6sYkaR2nG
 0YP0nr1byxkPPlqtvJwl+Ai6t6e2P9dYKXh5uCa46BwXqztPJxiOFCOPj73CKZIlkKfg
 kPfUKrFR7jWNXKvhV0ubAUBdvPnNtnerLjtNtzTwAbVvpV3pjXtkqjctE5YZVDBHZ47a
 sZ4A==
X-Gm-Message-State: AB4q+uFBlXpMqFIyVqcLUWk1gwWxRVhR6xuuJnVRFwHbxkRn+IP7ZMU+
 476yE0ngxkz/L+0d0OycgYSa9xJG2uneiOXeZfWo48mekvS7CIVmiFsnh2JMvro6RqCUd9hCDl0
 NHYoBW/n6X9/i
X-Gm-Gg: AZFdTZeAHOMQumKJ7XhwoNMAkJxMskjhYZcxnfp4IJYbX7VTFQ8kfrtghjTrwkORrxU
 HIcm7rZYsOpPDVajUHnMXGMtS07NyH7eZI7Gi26MZT9Ipiyjm0U8JDOT7Xwf1XrFwBpToCBGUma
 UtnBA6rAUrNzD0LLM2A1cUzpKBvO3fIM+XiQzQVnuIriO3kW6TsbAw4yVDvEbcLp0MNCzjYTo4J
 95Vq8pstWS66L9COzydmu80rwAfRqGikqzXitLpiBqJgUG0WwZ6xtAjWQhaC0W0+J1Obo6syoxN
 h/9bcfNxZQ3HbDI2RLNxAO1YshASKHd1xFg/h4sAgFF2yx5IK6m32QW9jMavpu/vzyAK4Ytxsxg
 qlsyEjXnVEJYJuGq+88e2+ctd1mayO0eX49y2ciGu5AWFDP1+WacKmdcg1tV4/owyMg0hgMboIL
 oMjIWl9hzHt+ij7MatEzNDZzU5bngppGWVGt4zGexm0T8oQFqOoO0JOfv8kgRafbqtRUYMPJ/Wp
 3r+KJVDcG+nkV1r1gPGPNA2oOI/sDBXSHk8G9coDwesEDl3323qVb0Mz7Qe9A7QDN8NZ5zvsyzN
 FdJ6PJ4oxaech7pN0TjwsF/DDfm44l4/dj+Qycc1Ts8HM8M40lvgyArZ66LLZo564A7bpF08vUB
 AZY5UyKynvda5527Q7unBg1OovNC7727T3z/ni654CZ5wUiay06jPLR34trhtV4ULpVbzrlSnmG
 59Qsvq6jG0f4IBdHPiS10CX33aybEwFet5+CcSRpPK6EMwMt8GZTmTpWtE2IhL64G3cSWIAsR1T
 kK1
X-Received: by 2002:a05:6820:6ac1:b0:71b:50a:711e with SMTP id
 006d021491bc7-725d510cd71mr84726eaf.44.1797463350320; 
 Wed, 16 Dec 2026 15:22:30 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961a2b50sm7267938a34.14.2026.12.16.15.22.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:22:29 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Kory Maincent <kory.maincent@bootlin.com>,
 Linus Walleij <linusw@kernel.org>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Andrew Goodbody <andrew.goodbody@linaro.org>
Cc: Anshul Dalal <anshuld@ti.com>, Alexey Charkov <alchark@flipper.net>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>,
 Michal Simek <michal.simek@amd.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Marek Vasut <marex@nabladev.com>, Simon Glass <sjg@chromium.org>
Subject: Re: [PATCH v4 00/14] Fix 'make check' errors
Date: Wed, 16 Dec 2026 17:22:23 -0600
Message-ID: <179746147007.938081.11656496273608240542.b4-ty@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 18:13:35 +0000, Andrew Goodbody wrote:

> Various tests can be run using 'make check', 'make qcheck' and 'make
> tcheck'. These have become broken and need fixing to be useful again.
> 
> Running 'make qcheck' fails on the binman test to check the version
> numbers of the tools are found as expected. Update the code for the
> tools that have been updated and no longer have their version numbers
> found by the code.
> 
> [...]

Applied to u-boot/next, thanks!

[01/14] binman: btool: lz4: Update version regex
        commit: bd609a08f241d414700e21cd4158bf535e3d93d7
[02/14] binman: bintool: Do not add empty argument
        commit: f817c085b1c956220b6425d49dfeb3c022dae1e2
[03/14] binman: btool: lzma_alone: Update version function
        commit: 52a601e66547811423cb380e33975a7142ce2b6e
[04/14] buildman: Use mock environment to ignore DTC variable
        commit: 05b74120e7fd72a2ca1528ac56afc5278ea7d9d8
[05/14] binman: Use mock environment to ignore DTC variable
        commit: e4775671c03f0b136aa40cfc129120b3c8c366b0
[06/14] buildman: Cope with empty CROSS_COMPILE in tests
        commit: d422ff4bd2272883f5fdfa7b4f252fc8ba3a1df2
[07/14] dtoc: test: Fix coverage by adding test
        commit: 34e670f9793a57a6a09f15e1a98c66d8f532e048
[08/14] test: Disable running event_dump test for make check
        commit: 9f53b173e5901a07cea86934d72d195c9ab9a7dd
[09/14] test: Build mkeficapsule in tree used by tests
        commit: 003e87eeb7148084affd099fcd7b2cc63aec5fe9
[10/14] test: Pass location of built tools to binman code coverage test
        commit: 7d084cce94f43440e7f0f3c6aa4ba7912f2ca578
[11/14] tools: Fix typo in name of command mkeficapsule
        commit: 225c7603b6752020a8a3d269d52057aa3a44480e
[12/14] buildman: Cope with CPP="gcc -E"
        commit: d8c10589b4334e6e9c962422a34c990c5ba9cccb
[13/14] test: Fix test_basic file system tests
        commit: ebad48b80c55fbb976064c421d01b9b1a9c25351
[14/14] test: Ensure ext4 file system is truly clean on creation
        commit: 08b5297ab582e2044ace6885545734b9a35ce212
-- 
Tom

