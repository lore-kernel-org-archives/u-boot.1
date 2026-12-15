Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1EA606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 14:13:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eUHnj8l4;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=dnIENuYr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EDC6E40355;
	Tue, 15 Dec 2026 14:13:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEHWofGMViuE; Tue, 15 Dec 2026 14:13:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 490804039C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797344010;
	b=gV+6O7v/VFreaF8BPxcAUWj4QPG0zrCv2UeWkuryBKPVX6SrPz6gDC6nxuZEJtnJGnEz
	 a6C7I1NFytA3lGL7XrhKjTwiSOHp7na3osEOhAHVh5N6kNZ02+qbH9QH+iQJhda+HRbah
	 hth2b7NCIJhAZeYj+b2oHr/3toXT6d7HfqR/L/Dpv4dWzpYbXS7nM44TfSO+1vV+jfpQj
	 rrAcwrelw7wFtu1RNH2ZeB4H4qhpJdLNzLMYXF5j2bBe47xanQqntuYtxcxlENB/9mPjz
	 SdN2+WHMU8lGeTNKKfwGa4/hWc4bJHDWHpEqu9Ng/8uwmONaVJXtfHG8AAEHTfW/Fmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797344010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=E7zi7evufmEzijoPy1Q/l2p7DyA7xvQMqtAicVpB0T4=;
	b=WYXa5uj7aBOTcFWseyykNUqEAlJnFadXSeJ7k+Eyrfh0cdSPkrqZIR0MOCoERyHP1+yK
	 6GLOpVLjChokKG68pmTyJq7Cxjt4yO1n713rXIM4UN6F8sYNMHw2ul0T03YXs9qdzj3zS
	 1t+QbwXDz26mWLx1zvb9Vwd+cAknPk9i5L+06t7xE8QERa82NipKA7MuC4HOiFaAm8kO1
	 O7YQ+CN56/yxUmO1QcuI9E75MMkzuc1H9HOMRdWgP2bDeDX72sgQWJOV/OjhQ8Ub2anRg
	 nTuCjShcIHSQQnh/EqGR3swlbdKZtF0TbiwY7QW473VH1RoKNAMRFDhI9b87jzvhgqA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797344010;
	bh=E7zi7evufmEzijoPy1Q/l2p7DyA7xvQMqtAicVpB0T4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eUHnj8l4FZqm8jY6yodiN8+IujgfLsyaPn+86DCmAd0MyqCcy/7DDQRDkfJupjI0O
	 STqEWsWyMpf4YmK9i7/C8mKrCL1YwT/0EiPvV5ohYeO/ETpZCIC/hzLy9j4vdwxfps
	 Hrad90seyCfw89dHcM8mAYColtxy1KpWwITaCAGe4WHprCAE8sLKIOKSPSL0HyUKJY
	 xgdnhowWIo6ZvfROo3AZnelTLdwZmsSqRXSxckeJB/KzWOE93LdZCt6JYpd9y4S2Rp
	 j0CgBMuUd15GerGO1yxsh0P8WX5Tz1JYen5wDrx3MOG1cxhdziAkbQCl0NqxwPj4sa
	 RsigijVL3SuwA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 490804039C;
	Tue, 15 Dec 2026 14:13:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F0D9F3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 45957405A7
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wUDDXXyNwYBd for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 97F47405A3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c32; helo=mail-oo1-xc32.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=dnIENuYr
Received: from mail-oo1-xc32.google.com (mail-oo1-xc32.google.com
 [IPv6:2607:f8b0:4864:20::c32])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 97F47405A3
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 14:13:26 +0000 (UTC)
Received: by mail-oo1-xc32.google.com with SMTP id
 006d021491bc7-71ad1db7e31so821458eaf.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 06:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797344005; x=1797948805;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7zi7evufmEzijoPy1Q/l2p7DyA7xvQMqtAicVpB0T4=;
 b=dnIENuYrknkZnq9Mtk+TMGwGZvZcEdXHGgPjzgA+5WCA4n89jqNQOcEGKUK2hBG3oe
 Z+62gh8h2//TgQc5EPEb/TnTf2jWx26dhX9NJdpPnkRbUXLgagBN3YuUItmabhrTwM6i
 uSoFMZ7q17gNokNFCTbo22CqxmrQUuN8cXdsk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344005; x=1797948805;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E7zi7evufmEzijoPy1Q/l2p7DyA7xvQMqtAicVpB0T4=;
 b=GDvFVg3/dy/jDgrezlbszIXpCPHa6ndyQWm3V+ZnZpnncg81vNTykq7Rs5fCQM6/TI
 hF31X9IvrVotOjN9KoFqM3Tmh/dfIdoVyEEI0Ey3Ma8LsLiGC46N20Yh1tqC9g84OzUO
 1KJ8OH8jYx8hjdRj1o67gQc5nR6wRKkiE4VAAB+hKY/CXTXjsjZUJSuJb2aFZiMxgekZ
 ttAP5EjXxY95VgQclVs0w+hPGV3OE6IqVA43hISfUHHl2meVlcPFUpEAdOeCl2KYwsH6
 MOAXhi7+BK3aMojiD5M267Nzc9RNgUiC6kXiiRRdPtbcZDmsmAw9PEURvjQGiA1uoeUF
 Rn7g==
X-Gm-Message-State: APuU4Z99CI9tJxySdUsqoJ/W17fOqm+bo3xq6+qswuc5rfDQpcXwIKoa
 tUBhk89SGlNIOGkRtsXknqGixlu30YIStZPsOSHEC0sG9qednph7ZCZ0y1MG5L0SQyU=
X-Gm-Gg: AZFdTZesepo/7MMw5a1opyJaHQ/aL1xr6ftkFmzh4c5twWhH5o/1xwgIuK+WltWxteT
 nABphZlYot29zr2Cgft3aavaB6wKQuVUMezDIst7ybvawvVq/17aKPGXsKWY1OUkmta5manr/e4
 lTlWa9xyesV8dCLsfa4I4oAg3pj+8uMGyWkM0ZVaR1xWyTfcVIIJN9cVTYglE9Oq3m5sEVal77D
 gkQIUljLoHf2D5YotlikX474Hu8kbCYLAVoI9+QXuFQt5CTwaU4qD5Q5zV/xfRENStAQmQ1XQVF
 X2Wy+XInUek+3Dq5YkcmIWm1LEJVhm2BFqwavTgbTFkyN/LyB1elKcGQza4XwtgbJo1GSrjxoyM
 vjPQJFPWNBu+WeB0CtKFFF57FkK6DW1HkRhyGgyTOvXpHpcOHZWeWab+V4kyZJtHwOA+UItfjNR
 8OG89/IZIAA7fF6r/RrXUtmAkPY7LgvK6SuEe2vhrc3WgE7bcaukTKPgCHnhF/RGT9nXX9WBCt8
 IA93nDrJlJZscealMxyOD87nhp2eo/vSxXkd3Nv0JjFpzHda8VL1QJ5b6r7yNUSI3wj/TSe+XdJ
 +Yg6W/5Cz4ue/Y76HKMcp+fl9IuWzsG2LzQDYXWBYuq6BTydSCsuyzqikYK8fS06nr1pB1j7n3t
 +AL1IC1pObDxOHujkpqElfZ0Ug5DjoHwvuyKIaM72/NsjAS/uEFqYlACFwkX5LgqF0Z7MAVZIE+
 q1pz7PM9Ip58ALYDfboY5xPjg7WQxQwg==
X-Received: by 2002:a4a:edc7:0:b0:71e:550:6ee6 with SMTP id
 006d021491bc7-71e055074d5mr154322eaf.19.1797344005144; 
 Tue, 15 Dec 2026 06:13:25 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa2f2e70sm1766941eaf.12.2026.12.15.06.13.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:13:24 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Cc: David Lechner <dlechner@baylibre.com>
In-Reply-To: <20261210153013.2975022-1-trini@konsulko.com>
References: <20261210153013.2975022-1-trini@konsulko.com>
Subject: Re: [PATCH] test/py, buildman: Update filelock package version
Message-Id: <179734400452.254654.11125255610365353600.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 08:13:24 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 09:30:13 -0600, Tom Rini wrote:

> The GitHub dependabot tool has reported 10 moderate and 50 low priority
> vulnerabilities with this package. Update to the latest version as the
> package once again.
> 
> 

Applied to u-boot/main, thanks!

[1/1] test/py, buildman: Update filelock package version
      commit: d86378da08f8a11f9807fa4bf787bf6be6635781
-- 
Tom


