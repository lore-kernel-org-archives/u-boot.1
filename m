Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF66606A32D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 17:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DE2G9zni;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPKBq9+t
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BFD2E80EF9;
	Mon, 14 Dec 2026 17:45:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0uoUfJ_NC50h; Mon, 14 Dec 2026 17:45:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 841E980E05
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797270322;
	b=jSdcXL1Fi56vvbPKfxA0nNdNwqPvzPfYjV9yDa/NQBBT9FbLsAm1vFYSoZbumkgpoMJt
	 KvQCfI0Kq8u9GDxviDJ/m+veBTKNu3SmRTipAtdCSy7ESkL/PA7+Smtpuo9R6nlH2OKay
	 eVCTg91/5WclUhPf5v/JVKfnttuHrdaMgeNTTFDl+ukibGj7jOgRjzsGqpZl7vbA5OsCr
	 u1oW/2VvMnK3BtoLR0zReZsh0cHRtuc3py4NCFgQeQ6j5gCbKwFjtqSZNWKZ+E3uCO3GM
	 PyZHkUQN24tf3i8ATUf7qxUvIKdwl8TnZRYAgNYA5LtZB/xFv6+94djnQTnDwg5WxOA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797270322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Q2GOv+xkUeJb8sANc2gWU3Y5Tlo3gU6efHasZr7QOTk=;
	b=pbuzvARKA9D3pd4IOaNm/kXnpD/piUNocjJ7oTYQ4NnzfOXLd8lnQAwa0iRU6xI0+U6C
	 mSUfEfLaIBZLch5hq3pw/lekyJyfwBglGKWiobPeokwdeSZXpMoLlv9eXFnr8cU0z0+EZ
	 qVp+7qFiyq8SmVGaDrG/vxFUvzPKmh+Y9HjFYDOI6MLCpuQq8nZVuQcHVqzappVdfV64K
	 3Aq11vgh9ON+bzDfgkhdrPoNGTIjuC7gPdLPKvoA83SmgO/3H+yEdSVa75tUxHABokAip
	 45+dL0Fm0rMyiArDwDCOyJ/H1OsAndqRNqBGxISNds/pQHpVz0hMKR8LYWsvytkkOyQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797270322;
	bh=Q2GOv+xkUeJb8sANc2gWU3Y5Tlo3gU6efHasZr7QOTk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DE2G9zniTF22JwJzYL1Dox3rUADySHyZyo+qZHgyB3/U7aLM9vsB4ap+HJBqaK+py
	 tf1k6UiQs5yZH6U6cqlPNPg+NNbPmmopAfneYm6yG6I5Qu1pE6SZJ8YhjiAknZk2gS
	 y3EQEe4E5kCmyvqUfzQKMJIMXRhe1eumN/BrRfj+sbTVtS6Sk6CcEvh2sjuYd5BuH8
	 e+yMI2f9Zb+UrkyoRC7npNj44tFmNk2pU8ejHOgT/Qd6dBGe5GworDGsQhK3aC++C/
	 uWEU/QDkeALFf00CwTToLBwn9DnwhAkG4N0VgZ4QeDpRIkbm/Ch3mch+Z+6eLmBuhP
	 asK4hpm4JhteQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 841E980E05;
	Mon, 14 Dec 2026 17:45:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 508B21BF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:45:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 360A1400AE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:45:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q2yw9kF2HMqD for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 17:45:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0FF3740076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e31; helo=mail-vs1-xe31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IPKBq9+t
Received: from mail-vs1-xe31.google.com (mail-vs1-xe31.google.com
 [IPv6:2607:f8b0:4864:20::e31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0FF3740076
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 17:45:19 +0000 (UTC)
Received: by mail-vs1-xe31.google.com with SMTP id
 ada2fe7eead31-7db39aa0479so193477137.1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 09:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797270318; x=1797875118;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Q2GOv+xkUeJb8sANc2gWU3Y5Tlo3gU6efHasZr7QOTk=;
 b=IPKBq9+tafYKhFxjahaPvOWOhFykY31Ydl+NmbFBpcU2lELq/dT5BV/1f6Od5Dl1hI
 P269nevdgUHL3EcASXJ5c0CT9EfHigjk8ryKL/ELsAvkyfdD4iBJKzajslA+2N2KJrrz
 JOD7TCxNEq/YvdqRn3gP2BI+acD/C+fSPa4THlmyVkaR6aWcosxxS2rEtW3Bmcijth33
 XkClbAuKcQwHpPFN2ZtI96cVcQDuTGGjmpXy9KXooXEVocfF4DSlEt2ytAOlSt9wRl/p
 w9FsJ3VHC+3tYg42N8AIpTL0zZN4OC6zh4z+x9qmTDkl1BU4SQndvRz6aNpLEnm083Wm
 TvkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797270318; x=1797875118;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Q2GOv+xkUeJb8sANc2gWU3Y5Tlo3gU6efHasZr7QOTk=;
 b=owJPEsKak4MUxi3J5ymuyDOA68kq4xB8SkG2+RgR9vUFw/SHUqcvstCqK6UEAEgFj+
 sqY/L+32KM/1RYZtxclm7KHa/tgiFe5E+c5JqVgAhwu0uJYRubUWFhfKe3sq7GtpBrYt
 9qpZzsf9WCJeo00jH/zwsMhOiyc0aOhpdVYSUWx1j/Z3prMM1SJyyd7+AWoMAdBApbDL
 KK66MLL9kbXPHJnk7r8LRt42l8XVls49Q65pcNfGy4YOxTNgngi8SLOMomUKhzygK/U3
 hQhRDivhTE/57ypVNVhrzPRiYcCiEFjUKIneQbFV15hRWei80Mg9vIZxhIPoSZppxydJ
 Na3A==
X-Forwarded-Encrypted: i=1;
 AL+hErH25uOXFynpTOUTom8VpXYFYYUSzVhM1g3yBxIRLNAmZD0nmhbD9QJsyWSKFJBzMTWFvMlXzwk=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFC5cgjbX2PaEV2WcNue4Zs6w9m66II5fzy5yNCYkfMXVq7DyAj
 fnVrTb50LRnnCI5wPVavcR7uBsGczFvWZTqFmN3BBmOEK5flqp9u7Cf2rC+m7S4QUcjmHTAeNvM
 na6CWIlUus3/rJUVaUCzOTYB5kcZMSqI=
X-Gm-Gg: AZFdTZfwtg/JcrInIkPtKJEZV0Lf/DODeQHi/Xp0rAiLEo0bnMUITkVXYCDZ56zPeIz
 hUavzlH0x+cXtI1HhLl7Eux92krtfXfNJowe8YhBAXlXTyIv5dpnfeBtuscooz5pZ7z9+02eLVa
 MLOXtPqDhLUcmURp5AtJ+3XBHh9lhM2v+zWdwp8FvJa5YxL7mupH2ICkLwf0tU3mmmxvVSvAWvQ
 YqCI/6Jv+y9KeiVsyoCUaLHbwuMPohFecPSKdEpDVSBJibI08es9cVOqz3tn1243cra03fCNaXB
 txLEax0HCjXGZbsz/gQjWmCrgXb24ntQ8Nodn+6T4oRYGABggWBxUILopfN1kNmBdqrFJLeD0NZ
 qGYJDpKqi4L4d+aGF5pdTGJC/UVQPNbL63CuXO3w38bdkNLc7Ona0NZQqJhEoaszhnjEuuFCWnY
 Ib5rz7Cw3qAv/+anTHhMOtldSyETVd8jZXKITFzqikSKTy3L8u4OQWgMXFgvSlChHHwGqjAC7yc
 OPt8Vi0JEES/1gzNxmG+c1LDba56Covvy/UrqC3WjFU+gY4Bycy
X-Received: by 2002:a05:6102:8095:b0:7d2:edb9:f213 with SMTP id
 ada2fe7eead31-7dbb7fabfb6mr323835137.24.1797270318403; Mon, 14 Dec 2026
 09:45:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207-submit-lwip-fastboot-v1-v4-0-32df5fe57584@gmail.com>
 <xhkdbfqw4ndgu.fsf@mkorpers-koolstof.csb>
 <CADvTj4qDLK+p_jNu_CqKokTf_nq7Q5kBTKM=OhC-ZeDvWVr5rQ@mail.gmail.com>
 <xhkdbcxr4np7v.fsf@mkorpers-koolstof.csb>
 <CADvTj4qG7bYBtUKxMAFGQfBP5PLum3Ko61X=3Ok2=Fw+P0S7yQ@mail.gmail.com>
 <xhkdb7bhcniho.fsf@mkorpers-koolstof.csb>
In-Reply-To: <xhkdb7bhcniho.fsf@mkorpers-koolstof.csb>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 10:45:06 -0700
X-Gm-Features: Aa3M54ppkdGlg4WZNgtg8ObGI4QK-oXE6b1ICjYzqrnhGEh2D5TkYEPVrpRkhRo
Message-ID: <CADvTj4ro5tvZwS9V-cUnccvGuZqqnZPG=v87Rber_nisSLxoww@mail.gmail.com>
Subject: Re: [PATCH v4 00/11] net: lwip: serve Fastboot over UDP and TCP
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Tom Rini <trini@konsulko.com>, Jerome Forissier <jerome.forissier@arm.com>,
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>, 
 Michal Simek <michal.simek@amd.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 Simon Glass <sjg@chromium.org>, Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>,
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>,
 Casey Connolly <casey.connolly@linaro.org>, 
 Sam Day <me@samcday.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
 Alessandro Rubini <rubini@gnudd.com>, Julien Masson <jmasson@baylibre.com>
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 5:40=E2=80=AFAM Mattijs Korpershoek
<mkorpershoek@kernel.org> wrote:
>
> On Mon, Dec 14, 2026 at 04:33, James Hilliard <james.hilliard1@gmail.com>=
 wrote:
>
> > On Mon, Dec 14, 2026 at 3:14=E2=80=AFAM Mattijs Korpershoek
> > <mkorpershoek@kernel.org> wrote:
> >>
> >> Hi James,
> >>
> >> On Fri, Dec 11, 2026 at 09:15, James Hilliard <james.hilliard1@gmail.c=
om> wrote:
> >>
> >> > On Fri, Dec 11, 2026 at 6:39=E2=80=AFAM Mattijs Korpershoek
> >> > <mkorpershoek@kernel.org> wrote:
> >> >>
> >> >> Hi James,
> >> >>
> >> >> Thank you for the series,
> >> >>
> >> >> On Mon, Dec 07, 2026 at 11:14, James Hilliard <james.hilliard1@gmai=
l.com> wrote:
> >> >>
> >> >> > Allow hosts to use Fastboot over Ethernet on U-Boot builds that u=
se
> >> >> > lwIP. The UDP server shares the legacy protocol handler so both s=
tacks
> >> >> > negotiate a session and give the host one response per sequenced =
request.
> >> >> > The TCP server handles length-prefixed frames across segment boun=
daries.
> >> >> >
> >> >> > Tested-by: Guillaume La Roque <glaroque@baylibre.com>
> >> >> > Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> >> >>
> >> >> On the 5 versions that have been send, I see that you've not respon=
ded
> >> >> on review comments.
> >> >
> >> > I've responded directly to review questions in this series, for exam=
ple:
> >> > https://lore.kernel.org/all/CADvTj4qwcCq1WENEy28BLdDQmADPCL3KG9Q=3D1=
o93YcenebnHZg@mail.gmail.com/
> >> >
> >> >> Please consider replying to review emails to explain your rationale=
 for
> >> >> these changes, rather than just sending another version without
> >> >> replying.
> >> >
> >> > Oh, I assumed respinning with a review directly addressed is
> >> > effectively a reply. For those cases should I reply with a link to
> >> > the respin addressing the review as well? I assumed that was
> >> > generally redundant in most cases(i.e. since I note the change in
> >> > the changelog) although I usually reply directly as well for cases
> >> > where my respin deviates from a reviewer request or where I need
> >> > to clarify something.
> >> >
> >> > I've been contributing to Linux related projects for around 10 years
> >> > and nobody has mentioned this as an issue previously from what
> >> > I recall:
> >> > https://lore.kernel.org/all/?q=3Djames.hilliard1@gmail.com
> >>
> >> It's probably up to personal preference. In a world where most
> >> maintainers are struggling to keep up with LLM-generated patches,
> >> I personally appreciate getting replies from a human.
> >
> > I've generally just tried to keep my postings minimal to not
> > spam mailing lists and avoid wasting maintainers time.
> >
> >> Working on community projects is difficult these days :(
> >
> > Yeah, I get it, big eternal september sort of situation and all.
> >
> >>
> >> On that topic, can you please confirm this series is not LLM-generated=
 ?
> >
> > If you're asking if this series is raw unreviewed LLM output the
> > answer is no.
>
> Ok, how have LLMs been used then? Being transparent about the usage of
> these would help.

I mean, I've used LLM's for self-review and testing along with
code/design prototyping as-needed.

I've found some techniques like LLM translated TLA+ formal
modeling of high complexity logic to be quite helpful for validation
of high complexity code, although that's often less of an issue
for u-boot than it is for some Linux subsystems where threading
and interrupts can add significant complexity that can be extremely
difficult to reason about when it comes to correctness.

I've found using LLM's for self-review can help a lot with reducing
the amount of manual review needed for patches by eliminating
many common issues before posting for review. Something that
I assume maintainers will appreciate a lot.

> For some suggestions, see:
> https://www.kernel.org/doc/html/latest/process/generated-content.html#gui=
delines
>
> >
> > Is there an issue with this series? I've had plenty of similar
> > lwip related series merged recently and those were fine right?
>
> I've still not had the courage to review all of this, but I think
> overall it's fine. I'm not the one merging this anyways (Jerome is) so
> it does not matter.
>
> This issue for me is the posting rate. 6 days between each version is
> not enough (at least for me) to get to review things.

Generally I make sure I have a minimum 24 hour spacing between
respins but otherwise I respin as-needed if there are merge conflicts
or changes requested from reviewers usually. Isn't that fairly typical?

>
> v4: 2026-12-07
> v3: 2026-12-01
> v2: 2026-11-29
> v1: 2026-11-23
>
> >
> >> U-Boot does not have an official document about AI usage but Tom's
> >> stance has been "please don't". See:
> >
> > I assume that just means don't post slop in practice?
>
> I don't think it just means "don't post slop" but I'll let Tom chime in h=
ere.

Personally I would feel like I would be wasting maintainers time
if I weren't self-reviewing my submissions using all available
tools to eliminate issues as much as feasible ahead of time.

I mean, to me, not using LLM's for self-review would be like not
checking for compiler warnings before submitting patches.

>
> >
> > It's not very clear what that means in practice since most u-boot
> > drivers will have kernel variants as well and those aren't likely to
> > be getting merged into the kernel without going through a bunch
> > of LLM reviews. So the u-boot side port will at a minimum have
> > typically been ported from LLM reviewed kernel code AFAIU.
> >
> >>
> >> https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-cat/
> >> https://lore.kernel.org/all/20261116211731.GL554944@bill-the-cat/
> >> https://lore.kernel.org/all/20261109172917.GQ3741582@bill-the-cat/
> >>
> >> >
> >> >> This is documented here:
> >> >> https://www.kernel.org/doc/html/latest/process/submitting-patches.h=
tml#respond-to-review-comments
> >> >>
> >> >> Which is linked in the U-Boot doc here:
> >> >> https://docs.u-boot-project.org/en/latest/develop/process.html#revi=
ew-process-git-tags
> >> >>
> >> >>
> >> >> Without replies, it may look suspiciously as AI usage, which is "pl=
ease
> >> >> don't" in U-Boot for now.
> >> >> See: https://lore.kernel.org/all/20261207180533.GK3176972@bill-the-=
cat/
> >> >>
> >> >> Thanks
> >> >> Mattijs
