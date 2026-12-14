Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AC5606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 12:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=P865fXQH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EjKv2nPI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 076F960712;
	Mon, 14 Dec 2026 12:40:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kmyKeE_ZBcoG; Mon, 14 Dec 2026 12:40:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5488606E7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797252011;
	b=a46BQnNDI+hDhxFhvaFTIkXi5fofoAlOM050aGdvqkVYXYUmLFok+ky/7Mcny4/6DfqE
	 56HVA9kafzoQqIxP5IsFId1puMoxsxaoSm03raDBx0+TEbkvIecK7oFprymwHfBQUPxhu
	 tlH55LwEbMML5SFL8wPv3Prv0rrB9suEtSA/lPsxurdZX2rdfxo2kWJzaFpcGXtlD6rO3
	 HyqO9k6g4Tq3dSEzUBbSpZ1IBr+SECG4qr4jOwnA0f8ZM+17cK764FdGR7MI4NEh3dun5
	 fLRbPZ6R6U1VOEKe+TwhMT4JlBK/olcgogBURgbdm+JWNBtpgfh4IptcUpe0Wag8ILA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797252011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=jei0TJ3UwAd0eJq2pWShKqpvSYYctY+Xa8MsIx8kwGc=;
	b=Yo7/zKSL2neQg3VhoU6Y41mYJdoiZJCgMY2v4GgnWh+6f/jrsyQSMqGU9MxoVvPYOmNz
	 gCKqSRAQ9Bu0q2JSGM7TAfPdf+cYdPA9d97uLLiMvTLAdNNpDKvYgrMGG8bjZqjwD63bp
	 i6QKKfhn94g4MD7TvHBEb/ugOPTG1mHwiMLulk1nEqyznQr88FEle9pCQZ58JwO8g0TKC
	 +uH4vsEZArqpEP/T1ySjPd6lSSlY4GcOa5B6mpXoFGxBMFLezScgR2qb/LyU+viZtsIdr
	 A+e79tRg8N1rnS60OCDO3UxVnmwrglRdZbLAZ7wKjoZNmavX8Nndovgp3O+Qw/YiEww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797252011;
	bh=jei0TJ3UwAd0eJq2pWShKqpvSYYctY+Xa8MsIx8kwGc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P865fXQHchVjG6PUHrJUnhFkJK2OxXqhhOFdyNwdPTAsQe04HEiu3nFYw0H7uDlhs
	 LPglqo4d/qRgCBegu4G72lZ9TDATd+09Z0pZAgC8KLpHwr6azXl2Gadg/mmfwWpWIW
	 W1KWORCKfaWJHP+Xme8XzU/sHNTmax6Asz+KS5dqs7jSsRIltyC+Zf9zclvdhIQZGl
	 ktFq7+uzexeylAQBxdCb8qW6EQslJVlOuMfQ2KoFjojpRNkwN9Ua8NarZoLoFF5D/+
	 5e4wd9Javf32eztouigaGbeuhuSn4uQYCOGB5ONa8nzzDxXTrkGduIF/RktZS8y+4s
	 dQGCDeMxruSzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5488606E7;
	Mon, 14 Dec 2026 12:40:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id E16D8111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:40:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D33C640588
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:40:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 00vrC2Nflx9P for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 12:40:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76E1D40586
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=mkorpershoek@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=EjKv2nPI
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 76E1D40586
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 12:40:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id BF8FA6213F;
 Mon, 14 Dec 2026 12:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0979B1F01566;
 Mon, 14 Dec 2026 12:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797252005;
 bh=jei0TJ3UwAd0eJq2pWShKqpvSYYctY+Xa8MsIx8kwGc=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=EjKv2nPItADRZ0uYRsUAfdkEx/jwWoaFMlzGN9nrtxCC5CIPHgC+Haj/S7cxNLgwj
 ifK9vMBq9BnXKKcKGscvt/a98Nz4+svw2NhA5FwzWihjWtRSr5yMtIajgg5FR4N3IE
 IMtOdnIBhQak2W+sbdj/S16QR4s01YVPrMLTDfVVPHar89TF1pGM3x2LAah1LJOCa7
 CQ8uNeIbVXIMMsz/Zmc2rPJg31oVDctOZcEXaPtz9yXwe00dUgAZC8YxF9JMJTK6v7
 +ajpRXx1LZnyHLR1EyvQqIdMvFmuMtQPid+othQOYHlc6nPXhlqcdIcKoD6noYuIuf
 0/DhqHjdBMFaA==
From: Mattijs Korpershoek <mkorpershoek@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>, Tom Rini <trini@konsulko.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, Guillaume La Roque
 <glaroque@baylibre.com>, Quentin Schulz <quentin.schulz@cherry.de>, Marek
 Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, Kuan-Wei
 Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, Vitor Sato
 Eschholz <vsatoes@baylibre.com>, Carlo Caione <ccaione@baylibre.com>, Petr
 Hodina <petr.hodina@protonmail.com>, Igor Opaniuk
 <igor.opaniuk@oss.qualcomm.com>, Shahriyar Jalayeri
 <shahriyar@byteray.co.uk>, Mingtian Li <limingtian@email.szu.edu.cn>,
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, Casey Connolly
 <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, Pengpeng Hou
 <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, Julien
 Masson <jmasson@baylibre.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
In-Reply-To: <CADvTj4qG7bYBtUKxMAFGQfBP5PLum3Ko61X=3Ok2=Fw+P0S7yQ@mail.gmail.com>
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
 <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
 <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
 <xhkdbcxr4np7v.fsf@mkorpers-koolstof.csb>
 <CADvTj4qG7bYBtUKxMAFGQfBP5PLum3Ko61X=3Ok2=Fw+P0S7yQ@mail.gmail.com>
Date: Mon, 14 Dec 2026 13:40:03 +0100
Message-ID: <xhkdb7bhcniho.fsf@mkorpers-koolstof.csb>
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

On Mon, Dec 14, 2026 at 04:33, James Hilliard <james.hilliard1@gmail.com> w=
rote:

> On Mon, Dec 14, 2026 at 3:14=E2=80=AFAM Mattijs Korpershoek
> <mkorpershoek@kernel.org> wrote:
>>
>> Hi James,
>>
>> On Fri, Dec 11, 2026 at 09:15, James Hilliard <james.hilliard1@gmail.com=
> wrote:
>>
>> > On Fri, Dec 11, 2026 at 6:39=E2=80=AFAM Mattijs Korpershoek
>> > <mkorpershoek@kernel.org> wrote:
>> >>
>> >> Hi James,
>> >>
>> >> Thank you for the series,
>> >>
>> >> On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmail.=
com> wrote:
>> >>
>> >> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that use
>> >> > lwIP. The UDP server shares the legacy protocol handler so both sta=
cks
>> >> > negotiate a session and give the host one response per sequenced re=
quest.
>> >> > The TCP server handles length-prefixed frames across segment bounda=
ries.
>> >> >
>> >> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
>> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
>> >>
>> >> On the 5 versions that have been send, I see that you've not responded
>> >> on review comments.
>> >
>> > I've responded directly to review questions in this series, for exampl=
e:
>> > https://lore.kernel.org/all/CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=3D1o9=
3YcenebnHZg@mail.gmail.com/
>> >
>> >> Please consider replying to review emails to explain your rationale f=
or
>> >> these changes, rather than just sending another version without
>> >> replying.
>> >
>> > Oh, I assumed respinning with a review directly addressed is
>> > effectively a reply. For those cases should I reply with a link to
>> > the respin addressing the review as well? I assumed that was
>> > generally redundant in most cases(i.e. since I note the change in
>> > the changelog) although I usually reply directly as well for cases
>> > where my respin deviates from a reviewer request or where I need
>> > to clarify something.
>> >
>> > I've been contributing to Linux related projects for around 10 years
>> > and nobody has mentioned this as an issue previously from what
>> > I recall:
>> > https://lore.kernel.org/all/?q=3Djames.hilliard1@gmail.com
>>
>> It's probably up to personal preference. In a world where most
>> maintainers are struggling to keep up with LLM-generated patches,
>> I personally appreciate getting replies from a human.
>
> I've generally just tried to keep my postings minimal to not
> spam mailing lists and avoid wasting maintainers time.
>
>> Working on community projects is difficult these days :(
>
> Yeah, I get it, big eternal september sort of situation and all.
>
>>
>> On that topic, can you please confirm this series is not LLM-generated ?
>
> If you're asking if this series is raw unreviewed LLM output the
> answer is no.

Ok, how have LLMs been used then? Being transparent about the usage of
these would help.
For some suggestions, see:
https://www.kernel.org/doc/html/latest/process/generated-content.html#guide=
lines

>
> Is there an issue with this series? I've had plenty of similar
> lwip related series merged recently and those were fine right?

I've still not had the courage to review all of this, but I think
overall it's fine. I'm not the one merging this anyways (Jerome is) so
it does not matter.

This issue for me is the posting rate. 6 days between each version is
not enough (at least for me) to get to review things.

v4: 2026-12-07
v3: 2026-12-01
v2: 2026-11-29
v1: 2026-11-23

>
>> U-Boot does not have an official document about AI usage but Tom's
>> stance has been "please don't". See:
>
> I assume that just means don't post slop in practice?

I don't think it just means "don't post slop" but I'll let Tom chime in her=
e.

>
> It's not very clear what that means in practice since most u-boot
> drivers will have kernel variants as well and those aren't likely to
> be getting merged into the kernel without going through a bunch
> of LLM reviews. So the u-boot side port will at a minimum have
> typically been ported from LLM reviewed kernel code AFAIU.
>
>>
>> https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
>> https://lore.kernel.org/all/20261116211731.GL554944@bill-the-cat/
>> https://lore.kernel.org/all/20261109172917.GQ3741582@bill-the-cat/
>>
>> >
>> >> This is documented here:
>> >> https://www.kernel.org/doc/html/latest/process/submitting-patches.htm=
l#respond-to-review-comments
>> >>
>> >> Which is linked in the U-Boot doc here:
>> >> https://docs.u-boot-project.org/en/latest/develop/process.html#review=
-process-git-tags
>> >>
>> >>
>> >> Without replies, it may look suspiciously as AI usage, which is "plea=
se
>> >> don't" in U-Boot for now.
>> >> See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-ca=
t/
>> >>
>> >> Thanks
>> >> Mattijs
