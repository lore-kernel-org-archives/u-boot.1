Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF401606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 22:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=qItogemU;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=huH1XfDS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B2FE60A98;
	Tue, 22 Dec 2026 22:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4MjeAHYoQWf6; Tue, 22 Dec 2026 22:12:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 885DE60901
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797977522;
	b=JQY8DblS9ks0QQJa9gPLMWoDuvIEOGU8F/CvyC7IFNvKV8sRZY4IHfvj5yP/uWQj4FGc
	 JJm9/mpvMRf65fSt8wC35SDcT5EndOPjzDTCXIDspxlTeHm10k3Lz0obtcHeKAzBsL4Rt
	 v+yagv9PAcs6iRNHUgoSzjCBpGX0R6CbXnJTL6x1VDwtmnDxOpa6MImsUqrV0dWC7qLfU
	 FEXnja29/Ha3Ew5KRS9AFNW7eVoIJGAMWTOoC474iVtxSTw6tT2Pxzbb/ZwHoEptwTukV
	 l+3P2RTO/yG/ixhM+sJCiw6CyJBzA0vokmLbJVOeq5AgmDvr7mFSHQRvLYJZgzeFWHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797977522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:DKIM-Signature:X-UI-Sender-Class:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Provags-ID:UI-OutboundReport:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Ha2Ys+se+n/crrNp/6F1KsobO8Tdk1os+Y+kYjEzQIQ=;
	b=Vlw4R8qrMgDufTfeYlml/ML6AMwNR4nnVI+U1DEYpe78+pixu65eFPLkXfXhV4ROmOOy
	 IEAjc86PS0PJxAgJVGPoAI3Wi0wSzh7MC0B1ZPOlrgRSbwy0smgHktFxTowPw65Vg/IuQ
	 S96nYVc+ztmw8yx2ZbfveYX/bgD9iRuh5BPluHbj9Aec7C/If2pTwAFmO1V2Kj2EudmoK
	 6VIuMlxWO+nrC+NOxjbm4tMNEPUGlQ6sMUj+chsNXinaETWoNAfJmR1YfczMzQvi4bxbk
	 eFT8ZPJB8GUSAPpXpanH/UqqaV0oEpEgdYfjmR/cu7+qdhFVaANWtDurm5tQ4D4xxnw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797977522;
	bh=Ha2Ys+se+n/crrNp/6F1KsobO8Tdk1os+Y+kYjEzQIQ=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qItogemUArYczHex4L9JH3t8MidXmpKT3tX0/Y1jxDl9OPzJp+K206lmfLawsdeSf
	 A3XZOgP4Y8HnhQVmyG/aSc1Ch10TtRUBwcA5MYYapYOnOruvQrQYG8UJkT2spq4XhS
	 00pQJYgmfXrT4KiumdFLAHxiSJHMJxAML8Jx/4+d6V6Ek3Nltdqpm/HtCYW3kO+dlF
	 nTDy2UxdpJ78RLQ4JjudOtWynP/3PfHLs1n+DWNCe29NJDcrqfu64KCdeHGco3rD79
	 c2iSkZKsjNIe9Efj7RDAa4Agduz2AbtG5BKQ+sZIlT3/mWnUtVMGkm/HZXbsyvYJ1J
	 7uxX8xS/9t5zQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 885DE60901;
	Tue, 22 Dec 2026 22:12:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 961B23F0
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:12:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8775380A65
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:12:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9bu3pGm7HA5x for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 22:12:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F3F138091C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=212.227.17.22
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=xypron.glpk@gmx.de; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmx.de header.i=xypron.glpk@gmx.de
 header.a=rsa-sha256 header.s=s31663417 header.b=huH1XfDS
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F3F138091C
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 22:11:59 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797977516; mf=PHh5cHJvbi5nbHBrQGdteC5kZT4=;
 rt=PHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:Kb4xWNWxBwru9rEioXsPmrvy4u/i
 Xd+1wmpVuNAem0sqwP+hUWJ0pOAXAqjv0IzClSkzKlzJ5FgN1aHtefwdy9Rs105e0UiRLB3Pzyv
 dB+mDgM9k3pjRa8OR3Mni8gcLyMkLrltmqSaA0jkToFBkwv9/2g2a3+Ldjfgk0fkuzXcnSk9tmB
 Nsuu09k2krSTrFd4V+H4IvD2MbW+swS99k1uBAzwpdIwUqxVFZS2Ylg7Ch9mYn8umECvDGshqlK
 ZrTS52sAhgShlAJYGr/w9AftMYuyszKuzH7DzI1W77NozAx+mgxHcNlHDZaI8rFzvPAvqViqu42
 EMd2zVakOEjkHg==;
Message-Instance: m=1; h=sha256: cKYsD5ZehIr6+nuD3aKiZySy+XBf0tC/U9mPTeLCuaQ=:
 Ekug2qUENMmhS2ByB+/83bJ69vc+d+ryPjyON0W2Ifg=, sha512:
 R/V7tK2fjqDUGcU6jA8yluMH64wWDo6Hd4Y+zh2nz8A3opSQS6l4ReBRQ1NLiWkywDiFsKYfvHa+yZa2xm1eDA==:
 Pe3oe7GVBxmuDw3K+iboz7cMFGUfN5zJ32xG6LZXB25pHi5aiH957xRqNMDR9/c0LHbxWQBDTdOO/blIFsc9LQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797977512; x=1798582312; i=xypron.glpk@gmx.de;
 bh=Ha2Ys+se+n/crrNp/6F1KsobO8Tdk1os+Y+kYjEzQIQ=;
 h=X-UI-Sender-Class:Date:From:To:CC:Subject:In-Reply-To:References:
 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=huH1XfDSnbUh3FlQbMDPCZ1Yf055bOASZuJ2IEDjcTzO5XfXulo27sb224/HizP9
 b8+crQMEMjqhc6Jm4Et26q9QrDFe+TabyBxbsduyfR5rpZJDyStmHgAwxBA2bOKWN
 dEjSIWgYQmUo/cFNvDh22UET203L47R1YtE4DkDJWOYkqbl7qkxsS0KUp51L9FH73
 iPHL7z+uMXQlrE5/tguVD+QZg4nTHLqpS3UMlY7EtjmzQwG1UlteJLH5V+p+EzrOU
 H0G9V7TtRAdIvx7bKFxDF10595V9eoZtAy2DvM9v4fLVaObXJOjtiZP0u1IcyRsYf
 Q/tIN2riuMLG5GS/yA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MYvcG-1xtCz93eSW-00YJE0; Tue, 22
 Dec 2026 23:11:52 +0100
Date: Tue, 22 Dec 2026 23:11:47 +0100
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Frieder Schrempf <frieder.schrempf@kontron.com>
CC: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Frieder Schrempf <frieder@fris.de>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
User-Agent: Thunderbird for Android
In-Reply-To: <4dc369ef-8c4b-4c3b-a064-fddbedee70cc@kontron.com>
References: <20261222130642.363748-1-frieder@fris.de>
 <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
 <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
 <C5677A14-8137-462B-B947-450D2F8772DB@gmx.de>
 <4dc369ef-8c4b-4c3b-a064-fddbedee70cc@kontron.com>
Message-ID: <3A8EE929-FC3D-4108-86F3-DCDFF2251FFD@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:QGpRW+VoAAQCnInKltgthtxJkSN/Yfkz30TBgs0ySvZxuThtWzM
 +FCWG7ID34ecIypBbVo2YTscl1eF2eiyJhPLP3fX/FtEqWihyip6mW2SuQJ61Rqlz5f55zo
 vcSZkJw5cg6/yV7bhXjGJOfGNoRNn3ku6uo/UyYhcr2EDg+IR03e+iKj8ay+3Meq9Uoo11s
 H0TOi4RlhXBxPfITps9NQ==
UI-OutboundReport: notjunk:1;M01:P0:CmGmBbrZeGc=;9oVpPEVQXUk8We8L4PAyihKQ8Op
 tPiCLt3BYU8vtLBM4oBaK5fRNlzG1P6nqd5PeTlJ6Bxx0hC4nJA8W5cPqeO4J8y+BX1/3oSSz
 +rN5K7f+5bJlIaneadOjxzhxrRU0QOT1Z3XjqtzeeTxeNlco8kmozUgUCMMMv+KgHFocsfzlj
 HwDwqqjnUWp5hl8bckw5tZOPRbjGO5og7s6sQtTfrf8aJ1mn02SzAwWWRZYDJnL10Xw06O20L
 RcarbJ07ISe8oVBreqeORY2/p9g04649FyobV6loaz3UL+CwXrfGwSrsGsmKgqxIFsbLTwJm4
 P1gCJSAq5DiX3uuV3mpQrYNS+COY1joF3q1daKT5SZ+dBpiimjihyZK+7NXJOsOK4C0ICOd9N
 0cMZbx5EHRNOhWpOxKr9nDc90ZFGbNjmhMzyLKGmnT34pfejgi7XfbOP+YeROK1GGiIp3jIkI
 xCNAyJBTA1XPR+b6xCKdjEoTZ6I7ucDwcuQjKua2ITNL5fvSTTBlRkvKPm/IlddX7Z/VGTNU1
 UY1w+yuo5L/5Tjthe869lOMEQBxNoT6O8ywliBGKYFLQveEyjgUpe057P65kjVk0Xyl3pUcwy
 wCR0FLrAIcm607X6RblJnnoAguA0Oo7apxPRHLBulX5rugq3UziIvxCd1paMVdrgngNRogA+W
 0nCLow7FOzSgDDmeJj8efuYKQ4JDcUg7jNkKJo4Jy2R8b6lqCeJpLLluAbwABtRsI7Dj/HGgP
 Sfjk9VqjSdemCMwhW/gHviq/83Q3NvWvdFOJXjGozkfp4Eu5rZY9PLZUxruhKYCWjnBzI+prF
 nc8T7MmfBA8CZWu+skPF1qy/c9vyDoxq/YEwuU/C0OK81RPDFmHIqj7BwwEnafr/yqCjoD3Ah
 IBq+/pkTeoDccIr7cdezOSEfGkB6eti98ChPKTFaG2KsMkuNSBNLnl1m+uSl9iRTGt6wl+QtW
 7OY1ZwM+uDvkhpuiSz54C30uz0JVtKff53t1p84FubBN/y/ZwcO8FriPjChH8A2INWxo8JADe
 yGKKXNsKT3f8w1yyrs8YCTzNV9JibFiuoQ0/qBFW3CSpe6gZGvNk6VXfVam3GXxTOoT3XK9M0
 m0KeU4jYTL3wgcP4wu1kOsNV5jg/ymLkLR26CbRKFUT9C2oN4+sYhFT3ShRsyHSm4C7HbWTMd
 gLS7SDf/QzK61KpqFb2N1vE8jMU6nU5w+PxvBYp7W9ijbheTD/bU1UcQKW4WY4/YJ9eWvT452
 LW7yvubEOlCHpYVE7G7S1pbV3Gch9eHDMQ8Bx0GLvXpeOeKyKDg8lVmWpITLax3j9HoDW3Jjj
 CzZwsr13NC7y4HWS6mfDzy0EfzGoqPpu/K02KFBDmBjJxikdEIocPP2GhN1tE3jmahyd+ew5n
 jRoR6RHMHXxY64HRjdaznLhsjKzzNLpLJosxzmi5RO8FrL87HYnz01lnmXnxKj6U2AmjfXWau
 WHDi84WHqVo3qCfzS+8ozfjvRhNBGuSh7OC36VuhxX+uvQWbMMwbgwzjVrFfGq457hGZEJ0yt
 +tB2F8M5lfqxFFhtACoMjE28JcuZnYbAw863cD5G9ZuaALxAjYwxxuQB8QbjiDbb+GJnF7Sex
 ImzijDwaM6pCwRQ+xsZ1i4vRHAyPnHdGeQnmhV5RaooDLO3DbYgzHFe3IF+AKE43eWXDDjpJV
 WIsJf1vBP6P2hRxiA6MS70JZRv6QtytduXj6mn2htn44OCen3dsJzBzcCD/L69AgagRZvA+lk
 /hbA9sq2kNw3MGP+Un5hVx+4WVQgicHfZ/TPbDNG+cIyoCPAsRIlXBn4h2j4rHjIc+3aFMyc/
 yBh+weKzoPhc74Bi9mo1FBQOHPnC+1z8hTPMqh3O0cpbuoZfVG2747hyu/BOqOlMwl2Rd/RjQ
 G4jyy3/d36VenFzsvltiCGww8RhxJrgwOTQ/izTbq3D+v5Cmenqs0GrkA8d67XfEUyq6cm/8P
 nII7daLBJ+5517IMkb/P7VdeiJhENLhqYRLcg3mJOPq6N339xdPSOa/PaPQJrAT9eaXUCzgyz
 7qVg53infms9xbaIEfpLgjo6RMbmkaNGWuKZ5LuRhU0vyUZBthvrtR3bvIcN6OHonEcwWO0CS
 ICTXoMtPsXE9I3A3FjbDFPklFPNhEc9ybuL66tMYKCF23C2VVMJHw4qikZ/JK4TeeT0a+HI0i
 vjsbLqkc3RJYRV8nmIhD4AbrxtTJnB3lvRhcsO1F8gIVO3dPkhfpucl2dm2TD0DPN/YbIqhhB
 h7cirF3Tjz/bMfnDGdcgztXFTY1usyoYpiR88wEkG0Ec0yciDFZeNyHnJooJc8Cf/+Fj6Msbg
 5FkmLOia2I0WrZr1H8FhPfDa5D8xGAYP6Gu37Lk1/6tSxvMjXCwxnDrvJGjMF+qXrJdejbWcm
 fq/U6VBifdPSE2EIXw3HuRZtW29OVRNrMaElNKAjhriFSvtErm/0kRrmzrjWBEF3tOWMnf4XX
 z1Rm/pvLFUl2/ShgpffX5fZHI7RaO7Pk9cu8on5bN6Ey3t5Qeo5l0gAlxB0XzUz5T5uYgBhDk
 uTKoUNoaiH/Y1z23ivNKpDPvXP6hHl7QmFxK4W1NbQk7zOfdSXpiL/Ij+q5incyfLR/A/yHw/
 /ODPJskfMiANzX6IxyHR4EerTHJtRXBKU7xOp7DTE3DYyWyJEwSGNLJRh/m+p8592vavk1ZQA
 31S9ZCBAOinnmpBoqqNBIhyK9BpqZNzgAbkkqxE9GYMrNpcR1uO1OseEzt24KSCLrsxJFhx/L
 2EX/Jcquhv4M2lJIjBtoEXmpnV6Wx7zriKos71amwU1iKHf8VemdUMTnNWPdZaHADcVD8e75G
 GElCtMrWolhca02r5oujcPYab87+gPEzf3NM2h5oEIeJfkvqLZo86JkZkJo607qak3Jgy4CU2
 RmdU0DBKivv1JtQiszgZdQZnuPIHlB60jZajNNwUQ9ZewJgsaGVMrs4tWGcKd+3TJkwhcqc8O
 uHU+SFhkrh759noYxhOdiFjezvv6lK9/hO3QsGorh73jDRZG3GuEJkD0VNnUe1gl50s8EOO+1
 dF57EP49hjxIWE2Dct94GXifPcAWGQijl5x7wIM5UWjoSFHtGdVOoZ8XEBNi+Fkp7YthDCQAn
 xZJ6H42BLMVe5xnM3Xr3Q0NUjF3GLXRMlgqiQvjORmakJtOxRm3/K3q724+Eq/dGphRmGwnx4
 FoHYUluWYHNgU9vMLZTTDs+kep7Y4YY7thtjnNUwQe6vSuvn2nNF1Vy2PjgBY7h5h7E7FTdds
 IyqHvBMSdfLfb5c3J/zFKQSQFuGG7XIt860QHXeGLHIhKI1Roqnm+OeMNFzViQm7U6vKpn9/9
 aVbgIscxmSEUOqHDCvHEZV4wdMRX6YXL6R4fKv3UNQAW2kZHAd6klFrWOVS0E9VxGXHmnEL/0
 WujQD1ZFiJS2uulp1vYVjlRWb8cBwnDXDkLF0JxXtQ9gquE6VG+EDP1n9mzsUyCRTqz5X+vFv
 Dr2b0UYNIhLHQE2BSEejfDN1cGQTQkNHH5F1MQfmiThTJIj+iNWMXNYFzqsgNX3YrZ1YvgvNC
 yfsZbOFOiKEBguIVgSrhScndbvZfdrbzNj0uO5NymM5KSLvz/dYGuaQET3+hhUN8E6jBR2fAm
 kldFnSeol5mdgYUPo66GxrcEydoSefDaibtJyEoMwxN54od5kvBgbhafDmqjrQ0SAdcCBe68P
 7vebslAYO7Lxf+GjoVWGxNut88m2CcMBa8sYKEVKDKlJCz87UhfMOw7P9p2e8d3BwHviomkr8
 2i2qV4MW+hsMVGpQ3ZfjcAfh26e+myGywo2EzvCR/tBPVlnGyFd7knVICyMMgSOKbMBXVzSy1
 12YA2KSKj0LXk1TtalQMLOaKKW3bKtFccDzHSix8WBB9ylE9FiLPKI6dgykC8ochq/2Q6NHFp
 Fhr5o4QpjNTWL8+i9z7OWta1Dh3P1vRc+TEH0a/P4iGNpcJvRuW+x6FQ0UkHU4fGjihd7YLFy
 GLwogVl1ONsFaQ/V0VhSmVJTms4oJBEZNH36vfFi18DHc0ofG2UxpT28MMRn4h1cTIvmGQkpy
 JbkBfUJ/F0qCKvlABdaNbuMIhhVVn162LM94/652UQ9JwPK6wrqvRrFEmgsK4EI5pak9DGRO5
 w9IQ3o4V3zsvYLsIXlf6DJiDyRxqPnCJ+DwVH+yhzWNshFpuPhSITu1x/dDUFQcrVAME6sqKr
 liiZdRg+vacVc97N+vepBToAx6Uuynd33dDgXHhVluU8uT9ANbBmBWXZs2sxZjJcBn8xHRDBN
 kONYTc0nDGrWYr7/7yPiyNP5lLGOMtTY8nhiUnc1HUa7Mu3laoP/8zix1jQZJXPM/gnFoevwK
 Syw5YrtYrrufT4CbWd8lt431efnusiiICSimUWW08qM9X4NDtg8JRbUuCSVHyQXBxmaObsBkS
 MLCnrcwk2i8xOecglCRgWjn4+Dc/LE+ymWhecCNHP7X3mp3SPykSZRsTfr5351PhKtvSHdN3M
 4qr8p2YPxeVuM6HrrFarkKiq4A0XX+wX5BQ1HNnKyE+p8WAwmfiMljBs9g8Ze7Eu3V9gsokd8
 Hs2ZJZAwZl8n3UBY7OYXyzUmdpYvEjIhek3i+iOA7moYHi81zh7t+1frwQGYBSuFmIhpPJ+GP
 /8W+rAiryV6uAZmLGGmTLqZ2qi44rOhgjWgnmN9QCcWdP09biQo51VZNmmsp10ZO2+6iP3hFz
 mbES14GgkYc+oY7CYMVaQyD0LQ9r8pAyBen6KrsVmT/7Qe4FRsbEPL81DzcWnf3PHY1nqOzdZ
 9NixZFATdBVwogZHcAzGMHv3NUzc3xb6i88J9a5muLrPY9Zm6fTJA+tdRQE1CPZ5OPAsar4cL
 qcaLMWQ4dqkVZGY9qLgh+cK5rpxr9+cbZ0girvyfJKCb5RF5DnFbqe3tTvqw25DycGKdHFLqv
 CR3CbKjyfjAg+TXV0Z8e/Lt0JmBlY4igFFpqN7SV+2CsLp1zWFgVzIK1uo5JdOBz1ag/yj93Z
 oLgImHpUS5I7Fm+mKqHKAJRaQE9YX9wnzRy1MvmTL42328RsI2PqRr7hZt0d5vINJXcOA+pxj
 oPGmtd+4IVDvkd6rFxUzvolLEAqM1Gy9BQqd7ZstgK7pwY5BqpSw30sSL7HfKIBph99goaO1B
 xiw1x66weesxJMdPkcoOSL4vXHk/ybWC0u0SJJx1MqsQeFpMMl1nNhW+vRS66fjdtcCP2RQ81
 6Z2vlt3ZwYhHnDlp4xhMfWOrSnguT7Qxiav7G4ekBOqdkV05Tm13PfSIGg2tE0kgtDWWUJ28M
 SuvqcMMETv7gd/oeSYnQX7CWAZwtAlZ23uL4HuWu/jmYrYIzmNkzght21oJQvuVCd44VthLol
 qFH2GHb9CGhH45/dsEhVvtO8Pep6iPPr/SLsH7pyTVu/HoUj2BKmazRrqgz56HFK9AG1MOroC
 Rsk32Go6M7MpJxZ2aTxvJyXuqD8MP9js7SOctzAfH25R7RcYg300Hsq7dOFigW+DgY5qx2HuY
 pK/KEKooU339/iNLIvPuUBvfgtUzJo9rynIvaoRabP1uHWHW0UC3EHGbC1t3COZ5Zdf4qKYan
 r+R44F3UnMLXKs8lebgXatKrHUN3ynNPD+mcaLyi9Ml/RwFUxTk60lv39S9b3ilDRHdwbKh29
 oaJwVhNL70GyASpgdfIylppk5PoiB6Ps6P0Kw6qRL3Ps47H9eThDNvxLhGEsHsVIn/eGgjPeg
 YPXX13YLoncdwDYYmZubbwWAM9+EwFm/HH1mEMcEvfWRdhctetlL0BVBh0rrGKqOoziigpsNX
 bcmTUEL2icJQMLyX73iVBxGF8Io8t4Bk+tOxKeTrifhCog+1Jh2szB6K+J6JacXdLPHsBmBcR
 BlcMpgeOFssvvawXKVtmcv60Lep+QjNBUne4JzOpK55/74nKpLsLyDJ80W7pY5AxmsfcT1u2K
 1EnJOS4Y/QFhwJIbcNBPwLtpGMqvY46GIBEmGs0TrQl1vto0hPspAizA7BJFPIxw4kACggr9a
 shGA8ejQyg4R1aQo7WjC2PJZTTnokhbDYV/M0VRaINhRMb9zmQdiC/Ag2cXt5x5HcmXp6x+sU
 aTGoglNRMYLX6MS0pAs/c7iXZrCpmA3v/kQzreQNbdfq+CJNGJ9KsC50x+tvWtlpHM5FrV9n/
 luDpQDdt6IDEUeXIRWNTB/sWcRTUagSNKy53ANQgiJ5lBrMV5nk7ZCXmCkWvwR8jCBIEfwd7U
 V1C9LF8hn3q9PPY/dIAUghB0tlqOq7cR9TB8aSx1vkigDfWdb4GSw29EBJanyzj+lqOKvp74u
 TAZnAG+7fMXoIUlWzqHj25xELu+28Mzo7Izq3ng9nY0g+9RiSV+PcNzKyRgdK6qNe+nI5BSSf
 wNd0VXC0yMg8JMzst68aE4TlpTdleknK2yQ9MCPvJ+eJJljqWwdhaSX/AiZNl5kjXA6gwKzk4
 swdmhAq3B6TN8mZ8U9tt8x88D9Q5/EwQFyvrGg5rNJDSBcFbYv0BOGHwEA+kvOuBPVwVRHOY4
 KsHeBX7368KARXUKODymVMP1PxGXHGAEZ+nJOYZzxNYTLnImaVAqisuSW6kJvoGCTsfQG/xqp
 Wda6icBuxncWE6L1kH6pHy2UdlQGWCKvvXy0sHyRo3qKyyGyeV2brR4nMO4UYhfeNoSFJ7y+/
 rdKrwwxsOYv9oXdLvOx0hX+0SPaALx8bohlZEvrCzR1zDTcTdbGQkqsDkpG1oBAJo2vqKX/rr
 rpT+rJhYErie/sJZ+SadP94HWBgL0wjBfUGVC8ZXPwKjF8vyeC0vwdW44GBqd2PPnygQ+0+1B
 Pnzdgxln7b9Kmef6NF3QT0nn6vsXNVWR6oQJtwxT96hHNvONqJ9h8MNBpkHph4uHY0C95gLsM
 aqygzJ6H3TI7AssdzTgheNf0H+jPoN4n6op5jhw+4dMpoWk90tClzqwCDCLBBQn8b2UfAJNJ+
 P3ZWnewrCeQUY5fdW0cs7sHTNOFFwKg6kCZuGl2yq+hEUAB5DsJJFFn1fMYKEr0SgVu6pcWBf
 w+I6gja4f8k2Jwwvqgsi7YCrI0hN6LgMfidTmWiEeS13u5zkN22VYssvQ4IaYSTFq+mrB4qWw
 uAXPBWBarYu53hcaPdoC0Z9AdvdQ1fBHirUpBTGniyIR5OWOWdp0MpI5zIpgOxpbJQosq+7Ax
 WdxOs2OAbAPfV692aQQ2wvNnwoQ1r4mVUoKyLUC5PR2OTDkdGq1V7x50ElrkApe2wqWJIcRMd
 4d0dDGxUB7mC6hprM+h4WTIHm2NpWTnGsaCoZIJToEq1lYqaHmynfZRN5LQz6wvxEZSqJHYE8
 +hAEvgUKSjgs+z0j3u53UhVYD12UAA1uNgAoCyUn8189gcW1z3XO93z0eoYgwy4vRCzkgJB+P
 xUu+0qwNwKcnLXAZCIDckwX63C2xfhK1snmdVrxUvZSfTgB+2/7Z/4J1g4=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 22=2E Dezember 2026 21:32:55 MEZ schrieb Frieder Schrempf <frieder=2Esch=
rempf@kontron=2Ecom>:
>On 22=2E12=2E26 21:00, Heinrich Schuchardt wrote:
>> Am 22=2E Dezember 2026 20:17:07 MEZ schrieb Frieder Schrempf <frieder=
=2Eschrempf@kontron=2Ecom>:
>>> On 22=2E12=2E26 19:33, Heinrich Schuchardt wrote:
>>>> Am 22=2E Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder=
@fris=2Ede>:
>>>>> From: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>>>>>
>>>>> The /chosen node tells the OS the U-Boot version (u-boot,version), b=
ut
>>>>> not which firmware release U-Boot is part of=2E A firmware image als=
o
>>>>> contains components that are built separately from U-Boot, such as T=
F-A,
>>>>> DDR training and trusted firmware, and a new release of any of them
>>>>> leaves u-boot,version as it is=2E The OS has no other way to read th=
eir
>>>>> versions=2E
>>>>>
>>>>> An update system needs to know whether the running firmware is the o=
ne
>>>>> an update was built for, and whether it is new enough=2E
>>>>>
>>>>> Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSI=
ON=2E
>>>>> If set, U-Boot adds them as u-boot,firmware-id and
>>>>> u-boot,firmware-version to /chosen=2E Both are empty by default, so =
that
>>>>> builds which are not part of a firmware release do not claim one=2E
>>>>>
>>>>> Tested with the sandbox fdt_test_chosen, with both options set and w=
ith
>>>>> both empty=2E
>>>>
>>>> If you are using UEFI, the different updatable software parts should =
be described in the ESRT table=2E
>>>>
>>>> Could you, please, elaborate on your use case=2E
>>>>
>>>
>>> Thanks! I already wrote a few lines on the use-case below=2E I'm not u=
sing
>>> UEFI=2E
>>>
>>>>
>>>>>
>>>>> Signed-off-by: Frieder Schrempf <frieder=2Eschrempf@kontron=2Ecom>
>>>>> Cc: Tom Rini <trini@konsulko=2Ecom>
>>>>> Cc: Heinrich Schuchardt <xypron=2Eglpk@gmx=2Ede>
>>>>> Cc: Ilias Apalodimas <ilias=2Eapalodimas@linaro=2Eorg>
>>>>> ---
>>>>> Use case: an A/B update system (RAUC) checks before installing a bun=
dle
>>>>> that the running firmware is the release the bundle was built for (s=
ame
>>>>> ID) and new enough (SemVer precedence)=2E Firmware built outside a r=
elease
>>>>> sets neither option and is reported as unreleased=2E
>>>>>
>>>>> Some related existing interfaces which do not fit:
>>>>>
>>>>>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and d=
oes
>>>>>    not change with the other components of the image=2E
>>>>>  - The firmware-version node (doc/device-tree-bindings/firmware/
>>>>>    firmware-version=2Etxt): holds the lowest supported version of
>>>>>    incoming EFI capsules per image GUID, not the version that is
>>>>>    running=2E Our boards boot Linux with booti through bootstd and g=
et
>>>>>    their firmware by other means (factory, uuu, RAUC)=2E
>>>>>  - SMBIOS: no kernel reads the SMBIOS tables from the DT=2E
>>=20
>> There is no SMBIOS information in a device-tree=2E The sentence above i=
s unclear=2E
>
>Sorry, what I meant was that there is smbios3-entrypoint being added to
>the chosen node in U-Boot [1] but nothing on the kernel side that would
>handle this=2E
>
>>=20
>>>
>>> See here ^^^
>>=20
>> SMBIOS and device-tree are both provided by U-Boot=2E
>>=20
>> SMBIOS table type 45 (Firmware Inventory Information) is where you shou=
ld describe versions of different firmware parts (like TF-A)=2E The U-Boot =
version is already available in table type 0=2E
>>=20
>> SMBIOS is one of the information sources for fwupdmgr=2E
>
>Ok, I see=2E It seems like the table type 45 would fit our needs=2E I als=
o
>found the kernel side now [2]=2E I just need to find out why it wasn't
>merged back then and how to get it unstuck=2E

Rob Herring (maintainer of the devicetree spec) suggested to define a prop=
erty for passing the address of the SMBIOS3 entry-point here (without "linu=
x," prefix):

https://github=2Ecom/devicetree-org/dt-schema/blob/main/dtschema/schemas/c=
hosen=2Eyaml

Cf=2E https://lore=2Ekernel=2Eorg/all/CAL_Jsq+421HUCRQB5ua9p2UBPi+sq8L0aSY=
pxVGgJpbpWu2MUQ@mail=2Egmail=2Ecom/

I guess this is where the work would have to be picked up=2E

Best regards

Heinrich

>
>Thanks!
>
>>=20
>[=2E=2E=2E]
>[1]
>https://git=2Eu-boot-project=2Eorg/u-boot/u-boot/-/commit/209bbc4e0032228=
c6ea17e2172a8a6b89756c4f5
>[2] https://lore=2Ekernel=2Eorg/all/20251031115917=2E713105-1-adriana@ari=
sta=2Ecom/

