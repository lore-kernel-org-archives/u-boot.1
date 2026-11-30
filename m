Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78444606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 18:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ncsxn5LX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZsh1NDP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9706406CA;
	Mon, 30 Nov 2026 18:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SZ7-3qCl_M9u; Mon, 30 Nov 2026 18:24:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D9936406C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796063050;
	b=rHvW4cfEU2RTMczB41REKmgWvVJNNOfQnpvytjfpOQuUxBI2kqLYarc0N43BLemBv2qS
	 puABjgOfNqHtDnrKUi5bfh3c5VMMehMoN7nFI8gfJr3DCp1E58fEOh/aYTY02XwHFbclw
	 Z+9TQvhCAUI0MRP43ip1/oeJ1yLxrZpJEv433Bnw0iceXxeMJWpmqnH8lE20ovEseYFNi
	 HuxYEAND7Q3tFwYuMCHtUmZ+2plHQ+HuWULFB5TIP3bYVEectWd9qXPdfRMCCcu4Eap7k
	 yhvwRVXLL1dYMKWcflaotbRpzx4Kp1KBTjKJov4WnRMK0KC69RvkWbVXn/2ca/4jxpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796063050;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=GQVuHlVgUtMiJNCaYEBzpgwk9qKUFI0EtOa9XjpkN1w=;
	b=TzlWW0xerbU7LA1buWs1kBoM3UE5zfLL4CSyBuf0R8ShRMWPavclmBhN96x00Z/qO7Ef
	 zAodTq1rcKGykEQPdzUJoGVYtQHutoTDdOJCly4vFImVN5AsI7fflE+n7k3AdiatrKMxc
	 Ykmxe9WQThRzgaV+wBqNH6+tdISm2iHfwUFlUkapW2Tujr2HrJqKgJv3ghbHZVHxCknLM
	 xQxZg6KzsOOYrd/+IMgOTIvEv4whAIoNtVF5E0UxeyK4BPWK6Ll9ilIE+cIftGjBX4tNO
	 6p95twNnAvMeSzrxy5p1cdjgMsqYqsyElPGSnPvIvpmIwBUAc4qk3ZNlH91QX5FNCaA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796063050;
	bh=GQVuHlVgUtMiJNCaYEBzpgwk9qKUFI0EtOa9XjpkN1w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ncsxn5LXBeA3+KYPYO8O/R2T/Xp1oxran0+yKaYBCJIr6YOhyciTFCj4gGPQrW9OO
	 W8kFt6bfVGoxa2/jjiz5oj8ucq/ST+cW/8ktkMgkEMRr9LvTQnpKdMkf4KX7wAZyls
	 OSJa8Qttpf00tTroMDY0C9K/s2SaMGfHSiBqQsT58tAv7R77Zzv5TfZ5htL9s2/E4f
	 zHYDQ0nol/GMekj6Sqind2pMWCowby0YSCmXxQpK8KPJrsSJdJAOQdGc9yjDU80XCi
	 ZBea0jeSv1MuaFrsXwNDKsbjapB3U0SRlqc/bctxqZWbzlmTCATkeRSvqZBNdDEkHF
	 OGG01EH0X4l5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D9936406C6;
	Mon, 30 Nov 2026 18:24:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 71274373
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:24:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6282D606CE
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:24:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQ063oJBwc0W for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 18:24:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72D88605E9
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::92d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::92d; helo=mail-ua1-x92d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gZsh1NDP
Received: from mail-ua1-x92d.google.com (mail-ua1-x92d.google.com
 [IPv6:2607:f8b0:4864:20::92d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72D88605E9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 18:24:07 +0000 (UTC)
Received: by mail-ua1-x92d.google.com with SMTP id
 a1e0cc1a2514c-99e0b348a05so2901126241.1
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 10:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796063046; x=1796667846;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GQVuHlVgUtMiJNCaYEBzpgwk9qKUFI0EtOa9XjpkN1w=;
 b=gZsh1NDP1lnnAL/QnA6CAixVO4melbhnUvsXg0dKFgeTliScxC1IVQ9hINYZLBBPKF
 lw7U9px+J/+PbFW/ox/ysRyuXNjFsye3vX0xEOksNoXpTOUsO5Han5FwjvlhmTCiXh1P
 E8kVCV6+pI5xUIIgL0rwz2iWoZ2zw0wHZ8isBbh0cd3az1IgUtvzbbf83KpZsCdT50yK
 +cmMDBCKW9yJjBNjjK9s3i/vvQn012K/cHhoh2Ho0uL5IQEf1MjZ6xs/KcvrpCap8pFj
 RS10ddZmzhOXluikFpBWfHMAUFu77qoAsKLeBtCY9cnMp74egdKidtLi5YIV5sI9CHvU
 5qZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796063046; x=1796667846;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GQVuHlVgUtMiJNCaYEBzpgwk9qKUFI0EtOa9XjpkN1w=;
 b=NEmUSMm/XUSs3n4yNWE5eLsO+e4JD0I4vN/IsZAZ5vrlPGPRmR+TSs0NSewrGoOmuz
 d37uygkkxvDCpwGDzzlE4lOTBqM+CuFPv3tLtKMquu2YlNCIjj/H5ocL2v0J54Ue50yh
 ATvG5r+DXYAl4iZz9j2zlQe345yl3dshn5JI7k9Y0PcPaU6yzH3a3MNywNnjv4D4AZfs
 RzIn8JzHxzwrHQbxmC3FLAzjdAz89eNIG68ibi1XjNqgTVguAMezUaBIxadRKv6KxPQH
 5aUgdaB2R6T9QmbcBat2+HcbrRMLkZzghwocBfGFdjyecWrLGCExIXYuk5KEROgd64sS
 WMsg==
X-Forwarded-Encrypted: i=1;
 AL+hErG8RtLUkgNz9VtSPJNM1dKTj1ION8PUUGXuens0GEOmKJ2p2Ut3FZZ56EpDmMnK7wGZ5NX/JN4=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/GtrFPv/h/NSvanMSj0JCVJDLq40yirlzUyfwYbQkUggbhPF1k
 UrDjglWi3Flj2CaQ5iLlyuCiCzkFd5sJrXzBie4QUjvVwbVNzxHh4msTMT8bbwtHZx0amBEyX6c
 3fSu9nMQpon6asl5VBN1rY8l+eWmcc1Y=
X-Gm-Gg: AZFdTZdeUjnrvf3sOiav6J1hU7sBuM9Vni7ill84J7rny32C3AGeEMjoKXHzTHXOK2d
 I5w/4CFMIIVKVVybOB+syd48/4GGe4aubCq+Yq/vpjsFYMn9jrPQgr4lcy42+Afoez0/HVlMvNU
 PJsLYkLrZV/JlM2A8xlDXJNiBg8RliA7VQRDRuWIp/V9u2ezLd4TH1avKKC7R87lTA2r/jmftLx
 BfEFCLni2ip4Mt3bCr+oRDUxzJbBohbSKigCXd8YCPfo/vbC+gKCzS848OyiTPhHHrCuXumIDe9
 vjiWA1fdQ+yz8CtfMa4Kx7kE0hQI/SXJ8P0fZnDlB+wpMoA+GbT7NlZFMjDcPr8rKIb9bwJhEEG
 LnVob7/z3hgZ1a5KebsJG35AkWOyF6Rjj9MNKB4iC5WqS6sbTo+ull9b/kR4PPtHqW++iO8GYSf
 wXBnloFi5thLIllLEtW2VIEs+ZR9Ad2I/o3vYIUTISnjp0GAw41nsWdWLQF+/hpR+Injmmxthzy
 ZFGPnFh+w+0zgUZmIja8z17McMDl1w=
X-Received: by 2002:a05:6122:e44b:b0:5ea:e324:7c19 with SMTP id
 71dfb90a1353d-5ee8adf4d71mr20328900e0c.3.1796063045776; Mon, 30 Nov 2026
 10:24:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261123-submit-lwip-wget-httpdstp-v1-v1-1-e1759174ab9a@gmail.com>
 <55dd0a77-5315-416f-bbe8-e952a03d874f@mailbox.org>
 <CADvTj4p9LJ+kwDSZ2fyw-P3fLEewbxN587dvF2OrpKQdY=k3Yg@mail.gmail.com>
 <CALeDE9M-r=p9TNEZEw4-4Ju-rKR3_wJx0ok_dgy4ykqGAADzyg@mail.gmail.com>
In-Reply-To: <CALeDE9M-r=p9TNEZEw4-4Ju-rKR3_wJx0ok_dgy4ykqGAADzyg@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 30 Nov 2026 11:23:54 -0700
X-Gm-Features: Aa3M54owgsbwx3Bo6Lwur6Kg3fyKF2Tr4RqEJ-y0nBvrBk8vTDY3yCiQeFYPlUc
Message-ID: <CADvTj4rX0RdTGQu3d+_CoyG+YUQ2ZRtX0BSBrHudm0hK3mHEBw@mail.gmail.com>
Subject: Re: [PATCH] cmd: wget: honor httpdstp for legacy arguments with lwIP
To: Peter Robinson <pbrobinson@gmail.com>
Cc: Marek Vasut <marek.vasut@mailbox.org>, u-boot@lists.u-boot-project.org, 
 Jerome Forissier <jerome.forissier@arm.com>, Tom Rini <trini@konsulko.com>, 
 Simon Glass <sjg@chromium.org>, Naveen Kumar Chaudhary <naveen.osdev@gmail.com>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 25, 2026 at 10:54=E2=80=AFAM Peter Robinson <pbrobinson@gmail.c=
om> wrote:
>
>
>
> On Tue, 24 Nov 2026 at 10:00, James Hilliard <james.hilliard1@gmail.com> =
wrote:
>>
>> On Mon, Nov 23, 2026 at 4:37=E2=80=AFPM Marek Vasut <marek.vasut@mailbox=
.org> wrote:
>> >
>> > On 11/23/26 11:13 PM, James Hilliard wrote:
>> > > The ADI boot scripts set httpdstp to 8000 and use wget to fetch
>> > > ${serverip}:/fitImage. With lwIP, wget still connects to port 80
>> > > because it omits the configured port when building the URL.
>> > >
>> > > Use httpdstp as the default port for [host:]path. Preserve a port
>> > > already present in the configured server address. Pass HTTP and HTTP=
S
>> > > arguments unchanged to the URL parser so an unsupported spelling is =
not
>> > > reinterpreted as an HTTP request to a different host.
>> > >
>> > > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>> > Do we actually want to keep perpetuating this legacy behavior or do we
>> > want to leave this behind and not complicate new code ?
>>
>> Not sure, I figure maybe try and get feature parity first and then clean
>> up unnecessary code afterwards to simplify migration to lwip.
>
>
> Personally I find the cleanup rarely happens and in 10 years time it'll s=
till be there.
>
> I think now is the right time to move, how long has the code actually bee=
n there in the legacy case, we haven't supported HTTP for that long.

Marek added httpdstp in December 2023 in commit 4caacb2f29f0
("net: wget: Support non-default HTTP port"); it first shipped in
v2024.01. The in-tree ADI boot environment still sets it to 8000.

J=C3=A9r=C3=B4me's suggested migration is possible: those wget calls can pu=
t
the port in the URL when moving to lwIP. The proposed patch preserves
existing environment and script behavior; it is not needed to make
lwIP fetch from a non-default HTTP port.
