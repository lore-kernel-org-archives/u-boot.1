Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58557606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 10:14:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=CEr4S0v7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1OwMV55
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27CEC80DFF;
	Mon, 14 Dec 2026 10:14:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kJ1ZGmm8UOZH; Mon, 14 Dec 2026 10:14:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2862380DF7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797243290;
	b=l5DS5YVeRTz2az67cN5Pgawob5xUMRwMYFcvVZzxkHjvPz2soZgPpvpI4v5bfjSi+nGm
	 jhuqfextQ0QY7hZapmcnF8nFmISof4JJaXSxclyRTLiW1e5vSZ2rGvX8JbjExZpbBSf65
	 AfrCx0gsCTdAh/uW+KXUKxe7o+vIsE54YH/t1LD1qh1obn7S/4avLYPlLJCzE9N9KA9nE
	 RNSfMHxVD5Lkbce6GFKORFUlhLsWOMb+w2OBumu9A5rP340jptjGPQfYcwFihwFkpRzxi
	 L9EAzkh9bBgYaIGu1ROjRQ3PyNTr5lWUJvlNXG+JvulYXRGRt9gXLaH4lpjBpvfBvOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797243290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ZGGk5V3j/Ym4SvqSSkywmKmvwStQgLDV8dVzdMaGQoM=;
	b=QkAsaKRUk7ByYTtxNXvM7W/8znXTqeWNbe09w04tKBHcVgsRtieq365TIcg4MSAsmrLT
	 IlXAFJOHrItWaozR/zzYVRLdEhIVNlt4FPCJuc2NnMsB2bHGBCRJCJK9H0E8S/ksoDHqM
	 qqoynQX/IrbUyqq4rEtDG2ay8syOGje5+jkOVl8PUWSW6+nFMGT+Su3lteqD+1VTpXGcm
	 0X5BP7n7XMf+j80vd1U1AfLIcl6tz1kep2KDYuJBDP2yqz0NS1lcMQyNvzIKOwNQ9c4ud
	 6Dqn+83Gd/rbW+QkbrJbRHnWDEEsz5cBwLRLnCmwyTbZ4DSz88sZ5Z9+10biT51ZWdw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797243290;
	bh=ZGGk5V3j/Ym4SvqSSkywmKmvwStQgLDV8dVzdMaGQoM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CEr4S0v7lJPYs2uW0Wkj2HN8z8ob0KLTkQTt+pG3e4P63B2JsRLHtdu7jVbPWpako
	 YXhs9sFyVygN5dA7Vf9qMl+VyEo+i2TPm5/ad/ABCKYMC/GXjJXjVDM5+grfl6cuNX
	 9XwFw6PEPAOLJ1WfAYOZVOzMYGGtMCP/Zd7sxlgaiazSMKTuVVq3hB1GHUiHz80E3d
	 oSTArnx/7EQXoqiXTrGGdtFs1Cfwi+2amjKqBLYzWleySAm3eQuxX59cgn1UoNDevo
	 C4XmcnziEXHI7eQMcS93hdeQzLb72Y1pXkoCCFBUbmZ1F3u9RrskLGboh6yDAddYKM
	 nVdQVP5tt42QA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2862380DF7;
	Mon, 14 Dec 2026 10:14:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 88D36778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:14:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7AE2960673
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:14:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sOpFx1SOX3o2 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 10:14:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 956E360649
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=o1OwMV55
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 956E360649
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 10:14:47 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9B3E940C12;
 Mon, 14 Dec 2026 10:14:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11FBB1F01563;
 Mon, 14 Dec 2026 10:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797243286;
 bh=ZGGk5V3j/Ym4SvqSSkywmKmvwStQgLDV8dVzdMaGQoM=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=o1OwMV55w2Flgm/5+cfiw1U5xkZ57+pgaTKfhB7iki1LbrOa663gNgQzej22zUrQh
 pw+8UEWG3h1kG/Xr3g6B/1iVCJQXlfL7eBrRr4gYmpAZYb9LfpynlRNsnhOl15hf+8
 xqHR88L3sALShG5l2XFS5ra0hXYqBtNhAHA1kvfkeedmff/+bvcm6wnR9IrtUAo66y
 QAKz5eQ/tUKu1sunnC8D31Uh9urwGvC3IqJkKUVEqjxhMjEfuBfc6gGzUeNEHQXybc
 rYxc58PXgwXTBFrWDERw2lyxJ+egYAa9VWzcDzKl7Aq8+rsD0rCxCgH29EGoWiK2Ut
 JzNSVskf5d3vw==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, Guillaume La Roque
 <glaroque@baylibre.com>, Tom Rini <trini@konsulko.com>, Quentin Schulz
 <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, Michal Simek
 <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass
 <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, Carlo
 Caione <ccaione@baylibre.com>, Petr Hodina <petr.hodina@protonmail.com>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, Shahriyar Jalayeri
 <shahriyar@byteray.co.uk>, Mingtian Li <limingtian@email.szu.edu.cn>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, Casey Connolly
 <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, Pengpeng Hou
 <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, Julien
 Masson <jmasson@baylibre.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
In-Reply-To: <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
 <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
 <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
Date: Mon, 14 Dec 2026 11:14:44 +0100
Message-ID: <xhkdbcxr4np7v.fsf@mkorpers-koolstof.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

On Fri, Dec 11, 2026 at 09:15, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Fri, Dec 11, 2026 at 6:39=E2=80=AFAM Mattijs Korpershoek
> <mkorpershoek@kernel.org> wrote:
>>
>> Hi James,
>>
>> Thank you for the series,
>>
>> On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmail.com=
> wrote:
>>
>> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
>> > lwIP. The UDP server shares the legacy protocol handler so both stacks
>> > negotiate a session and give the host one response per sequenced reque=
st.
>> > The TCP server handles length-prefixed frames across segment boundarie=
s.
>> >
>> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
>> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>>
>> On the 5 versions that have been send, I see that you've not responded
>> on review comments.
>
> I've responded directly to review questions in this series, for example:
> https://lore.kernel.org/all/CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=3D1o93Yc=
enebnHZg@mail.gmail.com/
>
>> Please consider replying to review emails to explain your rationale for
>> these changes, rather than just sending another version without
>> replying.
>
> Oh, I assumed respinning with a review directly addressed is
> effectively a reply. For those cases should I reply with a link to
> the respin addressing the review as well? I assumed that was
> generally redundant in most cases(i.e. since I note the change in
> the changelog) although I usually reply directly as well for cases
> where my respin deviates from a reviewer request or where I need
> to clarify something.
>
> I've been contributing to Linux related projects for around 10 years
> and nobody has mentioned this as an issue previously from what
> I recall:
> https://lore.kernel.org/all/?q=3Djames.hilliard1@gmail.com

It's probably up to personal preference. In a world where most
maintainers are struggling to keep up with LLM-generated patches,
I personally appreciate getting replies from a human.
Working on community projects is difficult these days :(

On that topic, can you please confirm this series is not LLM-generated ?
U-Boot does not have an official document about AI usage but Tom's
stance has been "please don't". See:

https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
https://lore.kernel.org/all/20261116211731.GL554944@bill-the-cat/
https://lore.kernel.org/all/20261109172917.GQ3741582@bill-the-cat/

>
>> This is documented here:
>> https://www.kernel.org/doc/html/latest/process/submitting-patches.html#r=
espond-to-review-comments
>>
>> Which is linked in the U-Boot doc here:
>> https://docs.u-boot-project.org/en/latest/develop/process.html#review-pr=
ocess-git-tags
>>
>>
>> Without replies, it may look suspiciously as AI usage, which is "please
>> don't" in U-Boot for now.
>> See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
>>
>> Thanks
>> Mattijs
